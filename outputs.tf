output "server" {
  value       = azurerm_mssql_server.this
  description = "The MSSQL server resource."
}

output "databases" {
  value       = azurerm_mssql_database.this
  description = "The MSSQL database resources."
}
