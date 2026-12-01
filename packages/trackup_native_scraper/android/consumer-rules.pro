-keep class com.trackup.native_scraper.** { *; }
-keepclassmembers class com.trackup.native_scraper.** {
    @android.webkit.JavascriptInterface <methods>;
}
