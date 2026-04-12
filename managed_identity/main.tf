resource "azurerm_user_assigned_identity" "this" {
  name                = var.name
  location            = var.resource_group.location
  resource_group_name = var.resource_group.name
  tags                = var.tags
}

resource "azurerm_role_assignment" "this" {
  for_each             = { for permission in var.permissions : permission.scope => permission }
  principal_id         = azurerm_user_assigned_identity.this.principal_id
  scope                = each.value.scope
  role_definition_name = each.value.role_name
}

