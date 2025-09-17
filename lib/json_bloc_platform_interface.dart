import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'json_bloc_method_channel.dart';

abstract class JsonBlocPlatform extends PlatformInterface {
  /// Constructs a JsonBlocPlatform.
  JsonBlocPlatform() : super(token: _token);

  static final Object _token = Object();

  static JsonBlocPlatform _instance = MethodChannelJsonBloc();

  /// The default instance of [JsonBlocPlatform] to use.
  ///
  /// Defaults to [MethodChannelJsonBloc].
  static JsonBlocPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [JsonBlocPlatform] when
  /// they register themselves.
  static set instance(JsonBlocPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
