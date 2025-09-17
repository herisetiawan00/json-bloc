#include "include/json_bloc/json_bloc_plugin_c_api.h"

#include <flutter/plugin_registrar_windows.h>

#include "json_bloc_plugin.h"

void JsonBlocPluginCApiRegisterWithRegistrar(
    FlutterDesktopPluginRegistrarRef registrar) {
  json_bloc::JsonBlocPlugin::RegisterWithRegistrar(
      flutter::PluginRegistrarManager::GetInstance()
          ->GetRegistrar<flutter::PluginRegistrarWindows>(registrar));
}
