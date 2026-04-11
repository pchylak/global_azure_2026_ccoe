resource "azurerm_service_plan" "this" {
  #checkov:skip=CKV_AZURE_212:Risk accepted
  #checkov:skip=CKV_AZURE_225:Temporary accepted
  name                = var.app_service_plan_name
  location            = var.resource_group.location
  resource_group_name = var.resource_group.name
  os_type             = "Linux"
  sku_name            = var.sku_name
  tags                = var.tags
}