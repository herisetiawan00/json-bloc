//
//  Generated file. Do not edit.
//

// clang-format off

#include "generated_plugin_registrant.h"

#include <json_bloc/json_bloc_plugin_c_api.h>
#include <json_component/json_component_plugin_c_api.h>

void RegisterPlugins(flutter::PluginRegistry* registry) {
  JsonBlocPluginCApiRegisterWithRegistrar(
      registry->GetRegistrarForPlugin("JsonBlocPluginCApi"));
  JsonComponentPluginCApiRegisterWithRegistrar(
      registry->GetRegistrarForPlugin("JsonComponentPluginCApi"));
}
