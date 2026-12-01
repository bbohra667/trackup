-keep class com.dexterous.flutterlocalnotifications.** { *; }
-keep class com.trackup.native_scraper.** { *; }
-keepclassmembers class com.trackup.native_scraper.** {
    @android.webkit.JavascriptInterface <methods>;
}
-keep class com.google.gson.** { *; }
-keepattributes Signature
-keep class * extends com.google.gson.reflect.TypeToken { *; }
