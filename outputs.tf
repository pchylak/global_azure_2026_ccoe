output "app_service_plan" {
  value = {
    name                = azurerm_service_plan.this.name
    id                  = azurerm_service_plan.this.id
    resource_group_name = var.resource_group.name
  }
  description = "required output for other modules."
}
