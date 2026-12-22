package com.trackup.app

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.Service
import android.content.Context
import android.content.Intent
import android.content.pm.ServiceInfo
import android.graphics.Color
import android.graphics.PixelFormat
import android.graphics.Typeface
import android.graphics.drawable.GradientDrawable
import android.media.AudioAttributes
import android.media.Ringtone
import android.media.RingtoneManager
import android.os.Build
import android.os.Handler
import android.os.IBinder
import android.os.Looper
import android.os.VibrationEffect
import android.os.Vibrator
import android.os.VibratorManager
import android.util.Log
import android.util.TypedValue
import android.view.Gravity
import android.view.View
import android.view.WindowManager
import android.widget.Button
import android.widget.LinearLayout
import android.widget.TextView

/**
 * Dedicated foreground service that displays TrackUp's edge-to-edge
 * `TYPE_APPLICATION_OVERLAY` full-screen alarm when an item changes while
 * TrackUp is in the background or closed from Recents.
 *
 * Uses a silent `IMPORTANCE_LOW` foreground notification so no redundant
 * heads-up banner covers the full-screen alarm.
 */
class AlarmOverlayService : Service() {
    companion object {
        const val EXTRA_TITLE = "extra_title"
        const val EXTRA_BODY = "extra_body"
        private const val LOG_TAG = "TrackUpAlarm"
        private const val CHANNEL_ID = "alarm_overlay_service_v1"
        private const val FGS_NOTIFICATION_ID = 10091
        private const val AUTO_STOP_DELAY_MS = 60_000L
    }

    private val mainHandler = Handler(Looper.getMainLooper())
    private var overlayView: View? = null
    private var ringtone: Ringtone? = null
    private var vibrator: Vibrator? = null
    private var autoStopRunnable: Runnable? = null

    override fun onBind(intent: Intent?): IBinder? = null

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        val title = intent?.getStringExtra(EXTRA_TITLE) ?: "High-Priority Alert"
        val body = intent?.getStringExtra(EXTRA_BODY) ?: "Tracked item changed."

        startSilentForeground()
        showOverlay(title, body)
        return START_NOT_STICKY
    }

    private fun startSilentForeground() {
        val nm = getSystemService(Context.NOTIFICATION_SERVICE) as? NotificationManager
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O && nm != null) {
            val existing = nm.getNotificationChannel(CHANNEL_ID)
            if (existing == null) {
                val channel = NotificationChannel(
                    CHANNEL_ID,
                    "Active Alarm Service",
                    NotificationManager.IMPORTANCE_LOW,
                ).apply {
                    description = "Keeps TrackUp's full-screen alarm active"
                    setSound(null, null)
                    enableVibration(false)
                    setShowBadge(false)
                }
                nm.createNotificationChannel(channel)
            }
        }

        val iconRes = resources.getIdentifier("ic_notification", "drawable", packageName)
            .takeIf { it != 0 } ?: applicationInfo.icon

        val builder = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            Notification.Builder(this, CHANNEL_ID)
        } else {
            @Suppress("DEPRECATION")
            Notification.Builder(this).setPriority(Notification.PRIORITY_LOW)
        }

        val notification = builder
            .setSmallIcon(iconRes)
            .setContentTitle("TrackUp Alarm Active")
            .setContentText("Tap to manage your alert")
            .setOngoing(true)
            .setOnlyAlertOnce(true)
            .build()

        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            startForeground(
                FGS_NOTIFICATION_ID,
                notification,
                ServiceInfo.FOREGROUND_SERVICE_TYPE_DATA_SYNC,
            )
        } else {
            startForeground(FGS_NOTIFICATION_ID, notification)
        }
    }

    private fun dpToPx(value: Int): Int = TypedValue.applyDimension(
        TypedValue.COMPLEX_UNIT_DIP,
        value.toFloat(),
        resources.displayMetrics,
    ).toInt()

    private fun showOverlay(title: String, body: String) {
        cleanupOverlayAndFeedback()

        val wm = getSystemService(Context.WINDOW_SERVICE) as? WindowManager ?: run {
            stopAndClear()
            return
        }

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
            setPadding(dpToPx(24), dpToPx(48), dpToPx(24), dpToPx(48))
        }

        val card = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            gravity = Gravity.CENTER_HORIZONTAL
            setPadding(dpToPx(24), dpToPx(32), dpToPx(24), dpToPx(28))
            background = GradientDrawable().apply {
                setColor(cardSurface)
                cornerRadius = dpToPx(28).toFloat()
                setStroke(dpToPx(1), cardBorder)
            }
        }

        val badgeIcon = TextView(this).apply {
            text = "⏰"
            textSize = 36f
            gravity = Gravity.CENTER
            val size = dpToPx(84)
            layoutParams = LinearLayout.LayoutParams(size, size).apply {
                bottomMargin = dpToPx(18)
            }
            background = GradientDrawable().apply {
                shape = GradientDrawable.OVAL
                setColor(coralSoft)
                setStroke(dpToPx(2), coral)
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
                bottomMargin = dpToPx(12)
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
                bottomMargin = dpToPx(10)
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
                bottomMargin = dpToPx(28)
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
                cornerRadius = dpToPx(999).toFloat()
            }
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                dpToPx(54),
            ).apply {
                bottomMargin = dpToPx(12)
            }
            setOnClickListener { stopAndClear() }
        }

        val openAppButton = Button(this).apply {
            text = "Open TrackUp"
            isAllCaps = false
            textSize = 15f
            setTypeface(null, Typeface.BOLD)
            setTextColor(creamText)
            background = GradientDrawable().apply {
                setColor(Color.TRANSPARENT)
                cornerRadius = dpToPx(999).toFloat()
                setStroke(dpToPx(1), cardBorder)
            }
            layoutParams = LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT,
                dpToPx(52),
            )
            setOnClickListener {
                stopAndClear()
                try {
                    val launchIntent = Intent(this@AlarmOverlayService, MainActivity::class.java).apply {
                        addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_SINGLE_TOP)
                    }
                    startActivity(launchIntent)
                } catch (e: Throwable) {
                    Log.w(LOG_TAG, "Failed to launch MainActivity from overlay", e)
                }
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

        val overlayType = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY
        } else {
            @Suppress("DEPRECATION")
            WindowManager.LayoutParams.TYPE_PHONE
        }

        val params = WindowManager.LayoutParams(
            WindowManager.LayoutParams.MATCH_PARENT,
            WindowManager.LayoutParams.MATCH_PARENT,
            overlayType,
            WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN or
                WindowManager.LayoutParams.FLAG_LAYOUT_NO_LIMITS or
                WindowManager.LayoutParams.FLAG_DRAWS_SYSTEM_BAR_BACKGROUNDS or
                WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON,
            PixelFormat.OPAQUE,
        ).apply {
            gravity = Gravity.FILL
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
                layoutInDisplayCutoutMode =
                    WindowManager.LayoutParams.LAYOUT_IN_DISPLAY_CUTOUT_MODE_SHORT_EDGES
            }
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
                fitInsetsTypes = 0
            }
        }

        try {
            wm.addView(root, params)
            overlayView = root
        } catch (e: Throwable) {
            Log.w(LOG_TAG, "Failed to add edge-to-edge alarm overlay view", e)
            stopAndClear()
            return
        }

        startAlarmFeedback()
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
        } catch (e: Throwable) {
            Log.w(LOG_TAG, "Failed to play overlay alarm ringtone", e)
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
        } catch (e: Throwable) {
            Log.w(LOG_TAG, "Failed to start overlay alarm vibration", e)
        }

        val stopper = Runnable { stopAlarmAudioOnly() }
        autoStopRunnable = stopper
        mainHandler.postDelayed(stopper, AUTO_STOP_DELAY_MS)
    }

    private fun stopAlarmAudioOnly() {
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

    private fun cleanupOverlayAndFeedback() {
        stopAlarmAudioOnly()
        val view = overlayView
        overlayView = null
        if (view != null) {
            try {
                val wm = getSystemService(Context.WINDOW_SERVICE) as? WindowManager
                wm?.removeView(view)
            } catch (e: Throwable) {
                Log.w(LOG_TAG, "Failed to remove alarm overlay view", e)
            }
        }
    }

    private fun stopAndClear() {
        cleanupOverlayAndFeedback()
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.N) {
            stopForeground(STOP_FOREGROUND_REMOVE)
        } else {
            @Suppress("DEPRECATION")
            stopForeground(true)
        }
        stopSelf()
    }

    override fun onDestroy() {
        cleanupOverlayAndFeedback()
        super.onDestroy()
    }
}
