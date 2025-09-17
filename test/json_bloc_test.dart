import 'package:flutter_test/flutter_test.dart';
import 'package:json_bloc/json_bloc.dart';
import 'package:json_bloc/json_bloc_platform_interface.dart';
import 'package:json_bloc/json_bloc_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockJsonBlocPlatform
    with MockPlatformInterfaceMixin
    implements JsonBlocPlatform {

  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final JsonBlocPlatform initialPlatform = JsonBlocPlatform.instance;

  test('$MethodChannelJsonBloc is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelJsonBloc>());
  });

  test('getPlatformVersion', () async {
    JsonBloc jsonBlocPlugin = JsonBloc();
    MockJsonBlocPlatform fakePlatform = MockJsonBlocPlatform();
    JsonBlocPlatform.instance = fakePlatform;

    expect(await jsonBlocPlugin.getPlatformVersion(), '42');
  });
}
