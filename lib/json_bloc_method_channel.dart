import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'json_bloc_platform_interface.dart';

/// An implementation of [JsonBlocPlatform] that uses method channels.
class MethodChannelJsonBloc extends JsonBlocPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('json_bloc');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>('getPlatformVersion');
    return version;
  }
}
