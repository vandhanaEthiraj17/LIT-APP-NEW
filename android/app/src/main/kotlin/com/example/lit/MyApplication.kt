package com.example.lit

import android.app.Application
import android.util.Log
import com.facebook.FacebookSdk
import com.facebook.appevents.AppEventsLogger

class MyApplication : Application() {
    override fun onCreate() {
        super.onCreate()
        // Initialize Facebook SDK early to avoid plugin registration errors.
        // Use the newer initialization API to avoid deprecation warnings.
        try {
            FacebookSdk.setAutoInitEnabled(true)
            FacebookSdk.fullyInitialize()
            // If fullyInitialize didn't mark SDK initialized yet, call the older initializer as a fallback.
            if (!FacebookSdk.isInitialized()) {
                Log.w("MyApplication", "FacebookSdk not initialized by fullyInitialize(), falling back to sdkInitialize")
                FacebookSdk.sdkInitialize(applicationContext)
            }
        } catch (e: Exception) {
            Log.w("MyApplication", "Facebook init via fullyInitialize failed, falling back to sdkInitialize: ${e.message}")
            try {
                FacebookSdk.sdkInitialize(applicationContext)
            } catch (ex: Exception) {
                Log.e("MyApplication", "Facebook sdkInitialize fallback also failed: ${ex.message}")
            }
        }

        // Now it's safe to activate app events (guard with isInitialized check)
        if (FacebookSdk.isInitialized()) {
            AppEventsLogger.activateApp(this)
        } else {
            Log.w("MyApplication", "Skipping AppEventsLogger.activateApp because FacebookSdk is not initialized")
        }
    }
}
