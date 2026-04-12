resource "azurerm_linux_web_app" "this" {
  #checkov:skip=CKV_AZURE_17:Most apps are public
  #checkov:skip=CKV_AZURE_88:azure files are configurable
  #checkov:skip=CKV_AZURE_222:Most apps are public
  #checkov:skip=CKV_AZURE_13:Most apps are public
  name                = var.app_service_name
  location            = var.resource_group.location
  resource_group_name = var.resource_group.name
  service_plan_id     = var.app_service_plan_id

  app_settings                    = var.app_settings
  key_vault_reference_identity_id = var.identity_id
  https_only                      = var.https_only
  logs {
    application_logs {
      file_system_level = "Verbose"
    }
    http_logs {
      file_system {
        retention_in_mb   = 30
        retention_in_days = 0
      }
    }
    detailed_error_messages = true
    failed_request_tracing  = true
  }

  identity {
    type         = "UserAssigned"
    identity_ids = [var.identity_id]
  }

  site_config {
    container_registry_use_managed_identity       = true
    container_registry_managed_identity_client_id = var.identity_client_id
    always_on                                     = var.always_on
    health_check_path                             = var.health_check_path
    ftps_state                                    = var.ftps
    http2_enabled                                 = var.http2_enabled
    health_check_eviction_time_in_min             = var.health_check_eviction_time_in_min
  }
  tags = var.tags

}
