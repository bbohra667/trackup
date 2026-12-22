package com.trackup.app

import android.app.Activity
import android.app.KeyguardManager
import android.app.NotificationManager
import android.content.Context
import android.content.Intent
import android.graphics.Color
import android.graphics.Typeface
import android.graphics.drawable.GradientDrawable
import android.media.AudioAttributes
import android.media.Ringtone
import android.media.RingtoneManager
import android.os.Build
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import android.os.VibrationEffect
import android.os.Vibrator
import android.os.VibratorManager
import android.util.TypedValue
import android.view.Gravity
import android.view.WindowManager
import android.widget.Button
import android.widget.LinearLayout
import android.widget.TextView

/**
 * Full-screen high-priority alarm activity launched for TrackUp items with
 * High-Priority Alarm enabled when a price or visual change alert triggers.
 */
class AlarmAlertActivity : Activity() {
    companion object {
        const val EXTRA_NOTIFICATION_ID = "extra_notification_id"
        const val EXTRA_PRODUCT_ID = "extra_product_id"
        const val EXTRA_TITLE = "extra_title"
        const val EXTRA_BODY = "extra_body"
        private const val AUTO_STOP_DELAY_MS = 60_000L
    }

    private val mainHandler = Handler(Looper.getMainLooper())
    private var ringtone: Ringtone? = null
    private var vibrator: Vibrator? = null
    private var notificationId: Int = -1
    private var autoStopRunnable: Runnable? = null

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O_MR1) {
            setShowWhenLocked(true)
            setTurnScreenOn(true)
        } else {
            @Suppress("DEPRECATION")
            window.addFlags(
                WindowManager.LayoutParams.FLAG_SHOW_WHEN_LOCKED or
                    WindowManager.LayoutParams.FLAG_TURN_SCREEN_ON,
            )
        }
        window.addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)

        notificationId = intent.getIntExtra(EXTRA_NOTIFICATION_ID, -1)
        val title = intent.getStringExtra(EXTRA_TITLE) ?: "High-Priority Alert"
        val body = intent.getStringExtra(EXTRA_BODY) ?: "Tracked item changed."

        setContentView(buildAlarmView(title, body))
        startAlarmFeedback()
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        setIntent(intent)
        notificationId = intent.getIntExtra(EXTRA_NOTIFICATION_ID, notificationId)
        val title = intent.getStringExtra(EXTRA_TITLE) ?: "High-Priority Alert"
        val body = intent.getStringExtra(EXTRA_BODY) ?: "Tracked item changed."
        setContentView(buildAlarmView(title, body))
    }

    private fun dp(value: Int): Int = TypedValue.applyDimension(
        TypedValue.COMPLEX_UNIT_DIP,
        value.toFloat(),
        resources.displayMetrics,
    ).toInt()

    private fun buildAlarmView(title: String, body: String): LinearLayout {
        val bgEspresso = Color.parseColor("#0F0C06")
        val cardSurface = Color.parseColor("#1E1810")
        val cardBorder = Color.parseColor("#3B3124")
        val coral = Color.parseColor("#E56B55")
        val coralSoft = Color.parseColor("#3D1E19")
        val creamText = Color.parseColor("#DFD7C0")
        val mutedText = Color.parseColor("#B5AC94")

        val root = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            gravity = Gravity.CENTER
            setBackgroundColor(bgEspresso)
            setPadding(dp(24), dp(48), dp(24), dp(48))
        }

        val card = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            gravity = Gravity.CENTER_HORIZONTAL
            setPadding(dp(24), dp(32), dp(24), dp(28))
            background = GradientDrawable().apply {
                setColor(cardSurface)
                cornerRadius = dp(28).toFloat()
                setStroke(dp(1), cardBorder)
            }
        }

        val badgeIcon = TextView(this).apply {
            text = "⏰"
            textSize = 36f
            gravity = Gravity.CENTER
            val size = dp(84)
            layoutParams = LinearLayout.LayoutParams(size, size).apply {
                bottomMargin = dp(18)
            }
            background = GradientDrawable().apply {
                shape = GradientDrawable.OVAL
                setColor(coralSoft)
                setStroke(dp(2), coral)
            }
        }

        val label = TextView(this).apply {
            text = "HIGH-PRIORITY ALARM"
            textSize = 12f
            letterSpacing = 0.14f
            setTypeface(null, Typeface.BOLD)
            setTextColor(coral)
            gravity = Gravity.CENTER
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT,
            ).apply {
                bottomMargin = dp(12)
            }
        }

        val titleView = TextView(this).apply {
            text = title
            textSize = 22f
            setTypeface(null, Typeface.BOLD)
            setTextColor(creamText)
            gravity = Gravity.CENTER
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT,
            ).apply {
                bottomMargin = dp(10)
            }
        }

        val bodyView = TextView(this).apply {
            text = body
            textSize = 16f
            setTextColor(mutedText)
            gravity = Gravity.CENTER
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT,
            ).apply {
                bottomMargin = dp(28)
            }
        }

        val dismissButton = Button(this).apply {
            text = "Dismiss Alarm"
            isAllCaps = false
            textSize = 16f
            setTypeface(null, Typeface.BOLD)
            setTextColor(Color.parseColor("#1A0F0D"))
            background = GradientDrawable().apply {
                setColor(coral)
                cornerRadius = dp(999).toFloat()
            }
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                dp(54),
            ).apply {
                bottomMargin = dp(12)
            }
            setOnClickListener {
                dismissAlarmAndFinish()
            }
        }

        val openAppButton = Button(this).apply {
            text = "Open TrackUp"
            isAllCaps = false
            textSize = 15f
            setTypeface(null, Typeface.BOLD)
            setTextColor(creamText)
            background = GradientDrawable().apply {
                setColor(Color.TRANSPARENT)
                cornerRadius = dp(999).toFloat()
                setStroke(dp(1), cardBorder)
            }
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                dp(52),
            )
            setOnClickListener {
                stopAlarmFeedback()
                cancelNotification()
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                    val keyguard = getSystemService(Context.KEYGUARD_SERVICE) as? KeyguardManager
                    keyguard?.requestDismissKeyguard(this@AlarmAlertActivity, null)
                }
                val launchIntent = Intent(this@AlarmAlertActivity, MainActivity::class.java).apply {
                    flags = Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_SINGLE_TOP
                }
                startActivity(launchIntent)
                finish()
            }
        }

        card.addView(badgeIcon)
        card.addView(label)
        card.addView(titleView)
        card.addView(bodyView)
        card.addView(dismissButton)
        card.addView(openAppButton)

        root.addView(
            card,
            LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                LinearLayout.LayoutParams.WRAP_CONTENT,
            ),
        )
        return root
    }

    private fun startAlarmFeedback() {
        try {
            val uri = RingtoneManager.getDefaultUri(RingtoneManager.TYPE_ALARM)
                ?: RingtoneManager.getDefaultUri(RingtoneManager.TYPE_NOTIFICATION)
            ringtone = RingtoneManager.getRingtone(applicationContext, uri)?.apply {
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.LOLLIPOP) {
                    audioAttributes = AudioAttributes.Builder()
                        .setUsage(AudioAttributes.USAGE_ALARM)
                        .setContentType(AudioAttributes.CONTENT_TYPE_SONIFICATION)
                        .build()
                }
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
                    isLooping = true
                }
                play()
            }
        } catch (_: Throwable) {
        }

        try {
            val pattern = longArrayOf(0, 600, 350, 600, 800)
            vibrator = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                val manager = getSystemService(Context.VIBRATOR_MANAGER_SERVICE) as? VibratorManager
                manager?.defaultVibrator
            } else {
                @Suppress("DEPRECATION")
                getSystemService(Context.VIBRATOR_SERVICE) as? Vibrator
            }
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                vibrator?.vibrate(VibrationEffect.createWaveform(pattern, 0))
            } else {
                @Suppress("DEPRECATION")
                vibrator?.vibrate(pattern, 0)
            }
        } catch (_: Throwable) {
        }

        val stopper = Runnable { stopAlarmFeedback() }
        autoStopRunnable = stopper
        mainHandler.postDelayed(stopper, AUTO_STOP_DELAY_MS)
    }

    private fun stopAlarmFeedback() {
        autoStopRunnable?.let { mainHandler.removeCallbacks(it) }
        autoStopRunnable = null
        try {
            ringtone?.stop()
        } catch (_: Throwable) {
        }
        ringtone = null
        try {
            vibrator?.cancel()
        } catch (_: Throwable) {
        }
        vibrator = null
    }

    private fun cancelNotification() {
        if (notificationId != -1) {
            try {
                val nm = getSystemService(Context.NOTIFICATION_SERVICE) as? NotificationManager
                nm?.cancel(notificationId)
            } catch (_: Throwable) {
            }
        }
    }

    private fun dismissAlarmAndFinish() {
        stopAlarmFeedback()
        cancelNotification()
        finish()
    }

    override fun onDestroy() {
        stopAlarmFeedback()
        super.onDestroy()
    }
}
