package com.example.flutter_meetup_whitelabel

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

// Note: BuildConfig will be generated after first build

class MainActivity : FlutterActivity() {
    private val CHANNEL = "com.example.flutter_meetup_whitelabel/brand"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler {
                call,
                result ->
            if (call.method == "getBrand") {
                // Get brand from BuildConfig (set by product flavor)
                val brand = BuildConfig.BRAND
                result.success(brand)
            } else {
                result.notImplemented()
            }
        }
    }
}
