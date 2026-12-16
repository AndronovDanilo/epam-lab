output "hostname" {
  value     = azurerm_key_vault_secret.redis_hostname.value
  sensitive = true
}

output "primary_access_key" {
  value     = azurerm_key_vault_secret.redis_primary_key.value
  sensitive = true
}
