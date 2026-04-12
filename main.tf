resource "azurerm_container_registry" "this" {
  #checkov:skip=CKV_AZURE_167:false-positive 
  #checkov:skip=CKV_AZURE_165:false-positive 
  #checkov:skip=CKV_AZURE_163:sku is option
  #checkov:skip=CKV_AZURE_139
  #checkov:skip=CKV_AZURE_166
  #checkov:skip=CKV_AZURE_237
  #checkov:skip=CKV_AZURE_233
  #checkov:skip=CKV_AZURE_164
  name                      = var.container_registry_name
  resource_group_name       = var.resource_group.name
  location                  = var.resource_group.location
  sku                       = var.sku
  admin_enabled             = false
  anonymous_pull_enabled    = false
  quarantine_policy_enabled = var.quarantine_enabled

  dynamic "georeplications" {
    for_each = var.georeplication_locations != null && var.sku == "Premium" ? var.georeplication_locations : []
    content {
      location                  = georeplications.value.location
      zone_redundancy_enabled   = georeplications.value.zone_redundancy_enabled
      regional_endpoint_enabled = georeplications.value.regional_endpoint_enabled
      tags                      = georeplications.value.tags
    }
  }

  tags = var.tags
}

resource "azurerm_role_assignment" "read" {
  for_each                         = toset(var.read_access)
  principal_id                     = each.key
  role_definition_name             = "AcrPull"
  scope                            = azurerm_container_registry.this.id
  skip_service_principal_aad_check = true
}

resource "azurerm_role_assignment" "write" {
  for_each                         = toset(var.write_access)
  principal_id                     = each.key
  role_definition_name             = "AcrPush"
  scope                            = azurerm_container_registry.this.id
  skip_service_principal_aad_check = true
}