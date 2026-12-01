package com.trackup.native_scraper

import android.annotation.SuppressLint
import android.content.Context
import android.net.Uri
import android.os.Handler
import android.os.Looper
import android.view.View
import android.webkit.CookieManager
import android.webkit.JavascriptInterface
import android.webkit.WebResourceError
import android.webkit.WebResourceRequest
import android.webkit.WebResourceResponse
import android.webkit.WebSettings
import android.webkit.WebView
import android.webkit.WebViewClient
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import org.json.JSONTokener
import java.io.ByteArrayInputStream
import java.util.concurrent.atomic.AtomicBoolean

class TrackUpNativeScraperPlugin : FlutterPlugin, MethodChannel.MethodCallHandler {
    private lateinit var applicationContext: Context
    private var channel: MethodChannel? = null
    private val mainHandler = Handler(Looper.getMainLooper())

    override fun onAttachedToEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        applicationContext = binding.applicationContext
        channel = MethodChannel(binding.binaryMessenger, CHANNEL_NAME).also {
            it.setMethodCallHandler(this)
        }
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        channel?.setMethodCallHandler(null)
        channel = null
    }

    override fun onMethodCall(call: MethodCall, result: MethodChannel.Result) {
        when (call.method) {
            "extractPrice" -> handleLoadAndRun(call, result, mode = Mode.EXTRACT_PRICE)
            "evaluateScript" -> handleLoadAndRun(call, result, mode = Mode.EVALUATE_SCRIPT)
            else -> result.notImplemented()
        }
    }

    private enum class Mode {
        EXTRACT_PRICE,
        EVALUATE_SCRIPT,
    }

    @SuppressLint("SetJavaScriptEnabled", "JavascriptInterface")
    private fun handleLoadAndRun(
        call: MethodCall,
        result: MethodChannel.Result,
        mode: Mode,
    ) {
        val url = call.argument<String>("url")
        val script = call.argument<String>("script")
        if (url.isNullOrBlank() || script.isNullOrBlank()) {
            result.success(null)
            return
        }

        val timeoutMs = ((call.argument<Number>("timeoutMs")?.toLong()) ?: 25_000L)
            .coerceIn(2_000L, 60_000L)
        val settleMs = ((call.argument<Number>("settleMs")?.toLong()) ?: 1_500L)
            .coerceIn(0L, 15_000L)
        val userAgent = call.argument<String>("userAgent") ?: ""
        val rawHeaders = call.argument<Map<*, *>>("headers") ?: emptyMap<Any?, Any?>()
        val headers = HashMap<String, String>()
        for ((k, v) in rawHeaders) {
            if (k != null && v != null) {
                headers[k.toString()] = v.toString()
            }
        }
        val blockedHosts = (call.argument<List<*>>("blockedHosts") ?: emptyList<Any?>())
            .mapNotNull { it?.toString()?.lowercase() }
        val blockedExtensions = (call.argument<List<*>>("blockedExtensions") ?: emptyList<Any?>())
            .mapNotNull { it?.toString()?.lowercase() }

        mainHandler.post {
            val completed = AtomicBoolean(false)
            val injected = AtomicBoolean(false)
            var webView: WebView? = null
            var timeoutRunnable: Runnable? = null
            var settleRunnable: Runnable? = null

            fun finish(payload: String?) {
                if (!completed.compareAndSet(false, true)) return
                timeoutRunnable?.let { mainHandler.removeCallbacks(it) }
                settleRunnable?.let { mainHandler.removeCallbacks(it) }
                val wv = webView
                webView = null
                if (wv != null) {
                    try {
                        wv.stopLoading()
                        wv.removeJavascriptInterface(BRIDGE_NAME)
                        wv.loadUrl("about:blank")
                        wv.destroy()
                    } catch (_: Throwable) {
                    }
                }
                result.success(payload)
            }

            try {
                val wv = WebView(applicationContext)
                webView = wv

                try {
                    CookieManager.getInstance().setAcceptCookie(true)
                } catch (_: Throwable) {
                }

                wv.settings.apply {
                    javaScriptEnabled = true
                    domStorageEnabled = true
                    loadsImagesAutomatically = false
                    blockNetworkImage = true
                    useWideViewPort = true
                    loadWithOverviewMode = true
                    mixedContentMode = WebSettings.MIXED_CONTENT_COMPATIBILITY_MODE
                    if (userAgent.isNotEmpty()) {
                        userAgentString = userAgent
                    }
                }
                wv.setInitialScale(50)

                val widthSpec = View.MeasureSpec.makeMeasureSpec(1080, View.MeasureSpec.EXACTLY)
                val heightSpec = View.MeasureSpec.makeMeasureSpec(915, View.MeasureSpec.EXACTLY)
                wv.measure(widthSpec, heightSpec)
                wv.layout(0, 0, 1080, 915)

                if (mode == Mode.EXTRACT_PRICE) {
                    val bridge = object {
                        @JavascriptInterface
                        fun onPriceResult(payloadJson: String?) {
                            mainHandler.post {
                                finish(payloadJson)
                            }
                        }
                    }
                    wv.addJavascriptInterface(bridge, BRIDGE_NAME)
                }

                wv.webViewClient = object : WebViewClient() {
                    override fun shouldInterceptRequest(
                        view: WebView?,
                        request: WebResourceRequest?,
                    ): WebResourceResponse? {
                        val reqUri = request?.url
                        if (reqUri != null && shouldBlockUri(reqUri, blockedHosts, blockedExtensions)) {
                            return WebResourceResponse(
                                "text/plain",
                                "utf-8",
                                ByteArrayInputStream(ByteArray(0)),
                            )
                        }
                        return super.shouldInterceptRequest(view, request)
                    }

                    override fun onReceivedError(
                        view: WebView?,
                        request: WebResourceRequest?,
                        error: WebResourceError?,
                    ) {
                        if (request?.isForMainFrame == true && !completed.get()) {
                            finish(null)
                        }
                    }

                    override fun onPageFinished(view: WebView?, finishedUrl: String?) {
                        if (completed.get() || finishedUrl == null || finishedUrl == "about:blank") {
                            return
                        }
                        if (!injected.compareAndSet(false, true)) return

                        if (mode == Mode.EXTRACT_PRICE) {
                            wv.evaluateJavascript(script, null)
                        } else {
                            val evalTask = Runnable {
                                if (completed.get()) return@Runnable
                                wv.evaluateJavascript(script) { raw ->
                                    finish(decodeJsString(raw))
                                }
                            }
                            settleRunnable = evalTask
                            mainHandler.postDelayed(evalTask, settleMs)
                        }
                    }
                }

                val guard = Runnable { finish(null) }
                timeoutRunnable = guard
                mainHandler.postDelayed(guard, timeoutMs)

                if (headers.isEmpty()) {
                    wv.loadUrl(url)
                } else {
                    wv.loadUrl(url, headers)
                }
            } catch (_: Throwable) {
                finish(null)
            }
        }
    }

    private fun shouldBlockUri(
        uri: Uri,
        blockedHosts: List<String>,
        blockedExtensions: List<String>,
    ): Boolean {
        val host = uri.host?.lowercase() ?: ""
        for (blocked in blockedHosts) {
            if (host == blocked || host.endsWith(".$blocked")) {
                return true
            }
        }
        val path = uri.path?.lowercase() ?: ""
        for (ext in blockedExtensions) {
            if (path.endsWith(ext)) {
                return true
            }
        }
        return false
    }

    private fun decodeJsString(raw: String?): String? {
        if (raw == null || raw == "null") return null
        return try {
            val value = JSONTokener(raw).nextValue()
            when (value) {
                is String -> value
                null -> null
                else -> raw
            }
        } catch (_: Throwable) {
            raw
        }
    }

    companion object {
        private const val CHANNEL_NAME = "com.trackup.app/native_scraper"
        private const val BRIDGE_NAME = "PriceBridge"
    }
}
