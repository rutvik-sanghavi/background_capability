library;

import 'src/background_capability_platform_interface.dart';

/// Enum representing the background refresh status
enum BackgroundRefreshStatus {
  /// Background refresh is enabled and available
  available,

  /// User has denied background refresh (iOS only)
  denied,

  /// Background refresh is restricted by system/parental controls
  restricted,
}

class BackgroundCapability {
  /// Gets the current background refresh status.
  ///
  /// Returns:
  /// - [BackgroundRefreshStatus.available]: Background refresh is enabled and available
  /// - [BackgroundRefreshStatus.denied]: User has denied background refresh (iOS only)
  /// - [BackgroundRefreshStatus.restricted]: Background refresh is restricted by system/parental controls
  static Future<BackgroundRefreshStatus?> getBackgroundRefreshStatus() async {
    final String? statusString = await BackgroundCapabilityPlatform.instance
        .getBackgroundRefreshStatus();

    switch (statusString) {
      case 'available':
        return BackgroundRefreshStatus.available;
      case 'denied':
        return BackgroundRefreshStatus.denied;
      case 'restricted':
        return BackgroundRefreshStatus.restricted;
      default:
        return null;
    }
  }

  /// Opens the platform-specific settings page where users can enable background refresh.
  ///
  /// On iOS: Opens the app's settings page
  /// On Android: Opens the app details page with background restrictions
  ///
  /// Returns true if the settings page was opened successfully.
  static Future<bool?> openBackgroundSettings() {
    return BackgroundCapabilityPlatform.instance.openBackgroundSettings();
  }
}
