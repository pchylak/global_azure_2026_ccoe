output "vault_id" {
  value       = azurerm_key_vault.this.id
  description = "The Azure Key Vault ID"
  depends_on = [
    azurerm_key_vault.this
  ]
}

output "vault_uri" {
  value       = azurerm_key_vault.this.vault_uri
  description = "The Azure Key Vault URI"
}

output "vault_name" {
  value       = azurerm_key_vault.this.name
  description = "The Azure Key Vault name"
}

output "keys" {
  value       = azurerm_key_vault_key.this
  description = "Created keys attributes reference"
}
