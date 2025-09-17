
import 'json_bloc_platform_interface.dart';

class JsonBloc {
  Future<String?> getPlatformVersion() {
    return JsonBlocPlatform.instance.getPlatformVersion();
  }
}
