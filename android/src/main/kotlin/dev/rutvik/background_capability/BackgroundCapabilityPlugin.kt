package dev.rutvik.background_capability

import android.app.ActivityManager
import android.content.Context
import android.content.Intent
import android.net.Uri
import android.provider.Settings

import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.MethodChannel.MethodCallHandler
import io.flutter.plugin.common.MethodChannel.Result

/** BackgroundCapabilityPlugin */
class BackgroundCapabilityPlugin: FlutterPlugin, MethodCallHandler {
  private lateinit var channel : MethodChannel
  private lateinit var context: Context

  override fun onAttachedToEngine(flutterPluginBinding: FlutterPlugin.FlutterPluginBinding) {
    channel = MethodChannel(flutterPluginBinding.binaryMessenger, "background_capability")
    channel.setMethodCallHandler(this)
    context = flutterPluginBinding.applicationContext
  }

  override fun onMethodCall(call: MethodCall, result: Result) {
    when (call.method) {
      "getBackgroundRefreshStatus" -> {
        result.success(getBackgroundRefreshStatus())
      }
      "openBackgroundSettings" -> {
        openBackgroundSettings()
        result.success(true)
      }
      else -> {
        result.notImplemented()
      }
    }
  }

  private fun getBackgroundRefreshStatus(): String {
    val activityManager = context.getSystemService(Context.ACTIVITY_SERVICE) as ActivityManager

    return if (activityManager.isBackgroundRestricted) {
      "restricted"
    } else {
      "available"
    }
  }

  private fun openBackgroundSettings() {
    try {
      // Open app details settings where users can manage background restrictions
      val intent = Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS).apply {
        data = Uri.parse("package:${context.packageName}")
        flags = Intent.FLAG_ACTIVITY_NEW_TASK
      }
      context.startActivity(intent)
    } catch (e: Exception) {
      // Fallback to general settings
      val intent = Intent(Settings.ACTION_SETTINGS).apply {
        flags = Intent.FLAG_ACTIVITY_NEW_TASK
      }
      context.startActivity(intent)
    }
  }

  override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
    channel.setMethodCallHandler(null)
  }
}
