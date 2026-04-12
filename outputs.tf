output "log_analytics_workspace_name" {
  description = "Log Analytics Workspace name."
  value       = azurerm_log_analytics_workspace.this.name
}

output "log_analytics_workspace_id" {
  description = "Log Analytics Workspace id."
  value       = azurerm_log_analytics_workspace.this.id
}

output "instrumentation_key" {
  description = "Application Insights instrumentation key."
  value       = azurerm_application_insights.this.instrumentation_key
}

output "connection_string" {
  description = "Application Insights connection string."
  value       = azurerm_application_insights.this.connection_string
}

output "id" {
  description = "Application Insights ID."
  value       = azurerm_application_insights.this.id
}

output "name" {
  description = "Application Insights name."
  value       = azurerm_application_insights.this.name
}
