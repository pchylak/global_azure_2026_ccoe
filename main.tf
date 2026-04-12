resource "azurerm_key_vault" "this" {
  #checkov:skip=CKV2_AZURE_32:Temporary accepted
  name                            = var.keyvault_name
  resource_group_name             = var.resource_group.name
  location                        = var.resource_group.location
  tenant_id                       = data.azurerm_client_config.current.tenant_id
  rbac_authorization_enabled      = true
  purge_protection_enabled        = true
  soft_delete_retention_days      = var.soft_delete_retention_days
  enabled_for_template_deployment = true
  sku_name                        = var.sku
  tags                            = var.tags
  network_acls {
    default_action             = var.network_acls.default_action
    bypass                     = var.network_acls.bypass
    virtual_network_subnet_ids = var.network_acls.virtual_network_subnet_ids
    ip_rules                   = var.network_acls.ip_rules
  }
}

resource "azurerm_role_assignment" "this" {
  for_each                         = { for permission in var.permissions : "${permission.principal_id}-${permission.role_definition_name}" => permission }
  principal_id                     = each.value.principal_id
  scope                            = each.value.scope
  role_definition_name             = each.value.role_definition_name
  skip_service_principal_aad_check = each.value.skip_service_principal_aad_check
  depends_on                       = [azurerm_key_vault.this]
}

resource "azurerm_key_vault_secret" "secrets" {
  count        = length(var.secrets)
  name         = var.secrets[count.index].name
  value        = var.secrets[count.index].value
  key_vault_id = azurerm_key_vault.this.id
  content_type = "text/plain"
  depends_on = [
    azurerm_role_assignment.this
  ]
}
resource "azurerm_key_vault_key" "this" {
  for_each     = { for key in var.keys : key.name => key }
  name         = each.value.name
  key_vault_id = azurerm_key_vault.this.id
  #checkov:skip=CKV_AZURE_112:Skipped due to https://github.com/bridgecrewio/checkov/issues/4874
  key_type = each.value.type
  key_size = each.value.size
  key_opts = [
    "decrypt",
    "encrypt",
    "sign",
    "unwrapKey",
    "verify",
    "wrapKey"
  ]
  expiration_date = each.value.expires_in != null ? timeadd(timestamp(), each.value.expires_in) : null

  lifecycle {
    ignore_changes = [
      expiration_date
    ]
  }

  depends_on = [
    azurerm_role_assignment.this
  ]
}
