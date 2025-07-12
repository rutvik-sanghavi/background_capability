import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'background_capability_platform_interface.dart';

/// An implementation of [BackgroundCapabilityPlatform] that uses method channels.
class MethodChannelBackgroundCapability extends BackgroundCapabilityPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('background_capability');

  @override
  Future<String?> getBackgroundRefreshStatus() async {
    final status = await methodChannel.invokeMethod<String>(
      'getBackgroundRefreshStatus',
    );
    return status;
  }

  @override
  Future<bool?> openBackgroundSettings() async {
    final result = await methodChannel.invokeMethod<bool>(
      'openBackgroundSettings',
    );
    return result;
  }
}
