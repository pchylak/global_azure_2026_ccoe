output "server" {
  value = azurerm_mssql_server.this
}

output "databases" {
  value = azurerm_mssql_database.this
}
