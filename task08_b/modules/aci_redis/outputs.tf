output "fqdn" {
  description = "FQDN of Redis in Azure Container Instance"
  value       = azurerm_container_group.this.fqdn
}

output "redis_hostname_secret_id" {
  description = "Key Vault secret ID for Redis hostname"
  value       = azurerm_key_vault_secret.redis_hostname.id
}

output "redis_password_secret_id" {
  description = "Key Vault secret ID for Redis password"
  value       = azurerm_key_vault_secret.redis_password.id
}
