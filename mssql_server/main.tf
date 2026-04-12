resource "random_password" "this" {
  length  = 36
  special = true
}

#tfsec:ignore:azure-database-enable-audit
#tfsec:ignore:azure-database-no-public-access
resource "azurerm_mssql_server" "this" {
  name                          = var.sqlServerName
  resource_group_name           = var.resource_group.name
  location                      = var.resource_group.location
  version                       = var.sqlServerVersion
  administrator_login           = var.sqlServerAdmin #checkov:skip=CKV2_AZURE_7:SQL Auth in use for now
  administrator_login_password  = random_password.this.result
  minimum_tls_version           = "1.2"
  public_network_access_enabled = var.public_network_access
  #checkov:skip=CKV_AZURE_113:Temporary accepted
  #checkov:skip=CKV2_AZURE_45:Temporary accepted
  #checkov:skip=CKV2_AZURE_27:Temporary accepted
  #checkov:skip=CKV_AZURE_24:Temporary accepted
  #checkov:skip=CKV_AZURE_23:Temporary accepted
  #checkov:skip=CKV2_AZURE_2:Temporary accepted
}

resource "azurerm_mssql_firewall_rule" "this" {
  name             = "AllowAzureServices"
  server_id        = azurerm_mssql_server.this.id
  start_ip_address = "0.0.0.0"
  end_ip_address   = "0.0.0.0"
  depends_on       = [azurerm_mssql_server.this]
  #checkov:skip=CKV2_AZURE_34:Temporary accepted
}

resource "azurerm_mssql_database" "this" {
  for_each = { for database in var.databases : database.name => database }
  name = format(
    "%s-%02s",
    replace(
      azurecaf_name.this.result,
      "mssql-${azurecaf_name.this.name}",
      "msdb"
    ),
    each.value.name
  )
  max_size_gb          = each.value.size
  server_id            = azurerm_mssql_server.this.id
  depends_on           = [azurerm_mssql_server.this]
  sku_name             = each.value.sku
  storage_account_type = each.value.storage_account_type
  collation            = each.value.collation
  #checkov:skip=CKV_AZURE_224:Temporary accepted
  #checkov:skip=CKV_AZURE_229:Temporary accepted
}