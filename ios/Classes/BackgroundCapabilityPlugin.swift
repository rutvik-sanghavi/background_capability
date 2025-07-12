import Flutter
import UIKit

public class BackgroundCapabilityPlugin: NSObject, FlutterPlugin {
  public static func register(with registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(name: "background_capability", binaryMessenger: registrar.messenger())
    let instance = BackgroundCapabilityPlugin()
    registrar.addMethodCallDelegate(instance, channel: channel)
  }

  public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    switch call.method {
    case "getBackgroundRefreshStatus":
      result(getBackgroundRefreshStatus())
    case "openBackgroundSettings":
      openBackgroundSettings()
      result(true)
    default:
      result(FlutterMethodNotImplemented)
    }
  }

  private func getBackgroundRefreshStatus() -> String {
    switch UIApplication.shared.backgroundRefreshStatus {
    case .available:
      return "available"
    case .denied:
      return "denied"
    case .restricted:
      return "restricted"
    @unknown default:
      return "restricted"
    }
  }

  private func openBackgroundSettings() {
    if let settingsUrl = URL(string: UIApplication.openSettingsURLString) {
      if UIApplication.shared.canOpenURL(settingsUrl) {
        UIApplication.shared.open(settingsUrl, options: [:], completionHandler: nil)
      }
    }
  }
}
