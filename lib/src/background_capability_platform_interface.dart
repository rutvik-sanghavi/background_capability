import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'background_capability_method_channel.dart';

abstract class BackgroundCapabilityPlatform extends PlatformInterface {
  /// Constructs a BackgroundCapabilityPlatform.
  BackgroundCapabilityPlatform() : super(token: _token);

  static final Object _token = Object();

  static BackgroundCapabilityPlatform _instance =
      MethodChannelBackgroundCapability();

  /// The default instance of [BackgroundCapabilityPlatform] to use.
  ///
  /// Defaults to [MethodChannelBackgroundCapability].
  static BackgroundCapabilityPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [BackgroundCapabilityPlatform] when
  /// they register themselves.
  static set instance(BackgroundCapabilityPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  /// Gets the current background refresh status.
  /// Returns 'available', 'denied', or 'restricted'.
  Future<String?> getBackgroundRefreshStatus() {
    throw UnimplementedError(
      'getBackgroundRefreshStatus() has not been implemented.',
    );
  }

  /// Opens the platform-specific settings page where users can enable background refresh.
  Future<bool?> openBackgroundSettings() {
    throw UnimplementedError(
      'openBackgroundSettings() has not been implemented.',
    );
  }
}
