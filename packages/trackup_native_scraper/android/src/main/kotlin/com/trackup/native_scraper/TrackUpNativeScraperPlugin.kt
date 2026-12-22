package com.trackup.native_scraper

import android.annotation.SuppressLint
import android.app.ActivityManager
import android.app.KeyguardManager
import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.graphics.Bitmap
import android.graphics.Canvas
import android.media.AudioAttributes
import android.net.Uri
import android.os.Build
import android.os.Handler
import android.os.Looper
import android.os.PowerManager
import android.provider.Settings
import android.util.Log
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
import java.io.ByteArrayOutputStream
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
            "captureScreenshot" -> handleCaptureScreenshot(call, result)
            "triggerFullScreenAlarm" -> handleTriggerFullScreenAlarm(call, result)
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

    @SuppressLint("SetJavaScriptEnabled")
    private fun handleCaptureScreenshot(
        call: MethodCall,
        result: MethodChannel.Result,
    ) {
        val url = call.argument<String>("url")
        if (url.isNullOrBlank()) {
            result.success(null)
            return
        }

        val timeoutMs = ((call.argument<Number>("timeoutMs")?.toLong()) ?: 30_000L)
            .coerceIn(5_000L, 60_000L)
        val settleMs = ((call.argument<Number>("settleMs")?.toLong()) ?: 2_200L)
            .coerceIn(200L, 15_000L)
        val viewportWidth = ((call.argument<Number>("viewportWidth")?.toInt()) ?: 1080)
            .coerceIn(360, 1440)
        val viewportHeight = ((call.argument<Number>("viewportHeight")?.toInt()) ?: 1920)
            .coerceIn(480, 2400)
        val scrollX = (call.argument<Number>("scrollX")?.toInt()) ?: 0
        val scrollY = (call.argument<Number>("scrollY")?.toInt()) ?: 0
        val cropLeft = (call.argument<Number>("cropLeft")?.toDouble())
        val cropTop = (call.argument<Number>("cropTop")?.toDouble())
        val cropWidth = (call.argument<Number>("cropWidth")?.toDouble())
        val cropHeight = (call.argument<Number>("cropHeight")?.toDouble())
        val preCaptureScript = call.argument<String>("preCaptureScript")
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
            val scheduledCapture = AtomicBoolean(false)
            var webView: WebView? = null
            var timeoutRunnable: Runnable? = null
            var settleRunnable: Runnable? = null

            fun finish(pngBytes: ByteArray?) {
                if (!completed.compareAndSet(false, true)) return
                timeoutRunnable?.let { mainHandler.removeCallbacks(it) }
                settleRunnable?.let { mainHandler.removeCallbacks(it) }
                val wv = webView
                webView = null
                if (wv != null) {
                    try {
                        wv.stopLoading()
                        wv.loadUrl("about:blank")
                        wv.destroy()
                    } catch (_: Throwable) {
                    }
                }
                result.success(pngBytes)
            }

            try {
                val wv = WebView(applicationContext)
                webView = wv
                wv.setLayerType(View.LAYER_TYPE_SOFTWARE, null)

                try {
                    CookieManager.getInstance().setAcceptCookie(true)
                } catch (_: Throwable) {
                }

                wv.settings.apply {
                    javaScriptEnabled = true
                    domStorageEnabled = true
                    loadsImagesAutomatically = true
                    blockNetworkImage = false
                    useWideViewPort = true
                    loadWithOverviewMode = true
                    mixedContentMode = WebSettings.MIXED_CONTENT_COMPATIBILITY_MODE
                    if (userAgent.isNotEmpty()) {
                        userAgentString = userAgent
                    }
                }

                val widthSpec = View.MeasureSpec.makeMeasureSpec(viewportWidth, View.MeasureSpec.EXACTLY)
                val heightSpec = View.MeasureSpec.makeMeasureSpec(viewportHeight, View.MeasureSpec.EXACTLY)
                wv.measure(widthSpec, heightSpec)
                wv.layout(0, 0, viewportWidth, viewportHeight)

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
                        if (!scheduledCapture.compareAndSet(false, true)) return

                        if (!preCaptureScript.isNullOrBlank()) {
                            wv.evaluateJavascript(preCaptureScript, null)
                        }
                        if (scrollX > 0 || scrollY > 0) {
                            wv.evaluateJavascript("window.scrollTo($scrollX, $scrollY);", null)
                        }

                        val captureTask = Runnable {
                            if (completed.get()) return@Runnable
                            try {
                                val fullBitmap = Bitmap.createBitmap(
                                    viewportWidth,
                                    viewportHeight,
                                    Bitmap.Config.ARGB_8888,
                                )
                                val canvas = Canvas(fullBitmap)
                                canvas.translate(-wv.scrollX.toFloat(), -wv.scrollY.toFloat())
                                wv.draw(canvas)

                                val outBitmap = if (
                                    cropLeft != null &&
                                    cropTop != null &&
                                    cropWidth != null &&
                                    cropHeight != null &&
                                    cropWidth > 0.02 &&
                                    cropHeight > 0.02
                                ) {
                                    val x = (cropLeft.coerceIn(0.0, 0.98) * viewportWidth).toInt()
                                    val y = (cropTop.coerceIn(0.0, 0.98) * viewportHeight).toInt()
                                    val w = (cropWidth.coerceIn(0.02, 1.0) * viewportWidth).toInt()
                                        .coerceAtMost(viewportWidth - x)
                                        .coerceAtLeast(1)
                                    val h = (cropHeight.coerceIn(0.02, 1.0) * viewportHeight).toInt()
                                        .coerceAtMost(viewportHeight - y)
                                        .coerceAtLeast(1)
                                    Bitmap.createBitmap(fullBitmap, x, y, w, h).also {
                                        if (it !== fullBitmap) fullBitmap.recycle()
                                    }
                                } else {
                                    fullBitmap
                                }

                                val outputStream = ByteArrayOutputStream()
                                outBitmap.compress(Bitmap.CompressFormat.PNG, 90, outputStream)
                                val bytes = outputStream.toByteArray()
                                outBitmap.recycle()
                                finish(bytes)
                            } catch (_: Throwable) {
                                finish(null)
                            }
                        }
                        settleRunnable = captureTask
                        mainHandler.postDelayed(captureTask, settleMs)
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

    private fun handleTriggerFullScreenAlarm(
        call: MethodCall,
        result: MethodChannel.Result,
    ) {
        val notificationId = (call.argument<Number>("notificationId")?.toInt()) ?: 9001
        val productId = (call.argument<Number>("productId")?.toInt()) ?: -1
        val title = call.argument<String>("title") ?: "High-Priority Alert"
        val body = call.argument<String>("body") ?: "Tracked item changed."

        mainHandler.post {
            try {
                val pkg = applicationContext.packageName
                val nm = applicationContext.getSystemService(Context.NOTIFICATION_SERVICE)
                    as? NotificationManager
                val channelId = "high_priority_alarm_v1"

                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O && nm != null) {
                    val existing = nm.getNotificationChannel(channelId)
                    if (existing == null) {
                        val channel = NotificationChannel(
                            channelId,
                            "High-Priority Alarms",
                            NotificationManager.IMPORTANCE_HIGH,
                        ).apply {
                            description = "Alarm-style alerts that bypass Quiet Hours"
                            enableVibration(true)
                            lockscreenVisibility = Notification.VISIBILITY_PUBLIC
                            setSound(
                                android.provider.Settings.System.DEFAULT_ALARM_ALERT_URI,
                                AudioAttributes.Builder()
                                    .setUsage(AudioAttributes.USAGE_ALARM)
                                    .setContentType(AudioAttributes.CONTENT_TYPE_SONIFICATION)
                                    .build(),
                            )
                        }
                        nm.createNotificationChannel(channel)
                    }
                }

                val alarmIntent = Intent().apply {
                    component = ComponentName(pkg, "$pkg.AlarmAlertActivity")
                    putExtra("extra_notification_id", notificationId)
                    putExtra("extra_product_id", productId)
                    putExtra("extra_title", title)
                    putExtra("extra_body", body)
                    addFlags(
                        Intent.FLAG_ACTIVITY_NEW_TASK or
                            Intent.FLAG_ACTIVITY_CLEAR_TOP or
                            Intent.FLAG_ACTIVITY_SINGLE_TOP,
                    )
                }

                val pendingFlags = PendingIntent.FLAG_UPDATE_CURRENT or
                    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
                        PendingIntent.FLAG_IMMUTABLE
                    } else {
                        0
                    }
                val fullScreenPendingIntent = PendingIntent.getActivity(
                    applicationContext,
                    notificationId,
                    alarmIntent,
                    pendingFlags,
                )

                val iconRes = applicationContext.resources.getIdentifier(
                    "ic_notification",
                    "drawable",
                    pkg,
                ).takeIf { it != 0 } ?: applicationContext.applicationInfo.icon

                val builder = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                    Notification.Builder(applicationContext, channelId)
                } else {
                    @Suppress("DEPRECATION")
                    Notification.Builder(applicationContext)
                        .setPriority(Notification.PRIORITY_MAX)
                }

                val notification = builder
                    .setSmallIcon(iconRes)
                    .setContentTitle(title)
                    .setContentText(body)
                    .setStyle(Notification.BigTextStyle().bigText(body))
                    .setCategory(Notification.CATEGORY_ALARM)
                    .setVisibility(Notification.VISIBILITY_PUBLIC)
                    .setAutoCancel(true)
                    .setContentIntent(fullScreenPendingIntent)
                    .setFullScreenIntent(fullScreenPendingIntent, true)
                    .build()

                val powerManager = applicationContext.getSystemService(Context.POWER_SERVICE)
                    as? PowerManager
                val keyguardManager = applicationContext.getSystemService(Context.KEYGUARD_SERVICE)
                    as? KeyguardManager
                val isScreenInteractive = (powerManager?.isInteractive ?: true) &&
                    !(keyguardManager?.isKeyguardLocked ?: false)

                val activityManager = applicationContext.getSystemService(Context.ACTIVITY_SERVICE)
                    as? ActivityManager
                val isAppForeground = activityManager?.runningAppProcesses?.any { proc ->
                    proc.processName == pkg &&
                        proc.importance == ActivityManager.RunningAppProcessInfo.IMPORTANCE_FOREGROUND
                } == true

                if (!isScreenInteractive) {
                    // Phone is locked or screen off — post CATEGORY_ALARM notification
                    // with setFullScreenIntent so Android wakes the screen and shows
                    // AlarmAlertActivity over the lock screen without a heads-up banner.
                    nm?.notify(notificationId, notification)
                    Log.i(ALARM_LOG_TAG, "Screen locked/off; posted fullScreenIntent notification")
                } else if (isAppForeground) {
                    // App is open — launch AlarmAlertActivity directly with zero heads-up banner.
                    try {
                        applicationContext.startActivity(alarmIntent)
                    } catch (e: Throwable) {
                        Log.w(ALARM_LOG_TAG, "Foreground AlarmAlertActivity launch failed", e)
                        nm?.notify(notificationId, notification)
                    }
                } else if (
                    Build.VERSION.SDK_INT >= Build.VERSION_CODES.M &&
                    Settings.canDrawOverlays(applicationContext)
                ) {
                    // App is in background or closed from Recents — start dedicated
                    // AlarmOverlayService so the edge-to-edge full-screen alarm survives
                    // WorkManager completion with ZERO redundant heads-up banner.
                    try {
                        val serviceIntent = Intent().apply {
                            component = ComponentName(pkg, "$pkg.AlarmOverlayService")
                            putExtra("extra_title", title)
                            putExtra("extra_body", body)
                        }
                        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                            applicationContext.startForegroundService(serviceIntent)
                        } else {
                            applicationContext.startService(serviceIntent)
                        }
                    } catch (e: Throwable) {
                        Log.w(ALARM_LOG_TAG, "AlarmOverlayService start failed; falling back to notification", e)
                        nm?.notify(notificationId, notification)
                    }
                } else {
                    nm?.notify(notificationId, notification)
                    Log.i(
                        ALARM_LOG_TAG,
                        "App in background without overlay permission; heads-up notification shown",
                    )
                }

                result.success(true)
            } catch (e: Throwable) {
                Log.w(ALARM_LOG_TAG, "handleTriggerFullScreenAlarm failed", e)
                result.success(false)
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
        private const val ALARM_LOG_TAG = "TrackUpAlarm"
    }
}
