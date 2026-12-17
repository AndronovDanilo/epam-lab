output "id" {
  description = "ID of the Storage Account"
  value       = azurerm_storage_account.this.id
}

output "name" {
  description = "Name of the Storage Account"
  value       = azurerm_storage_account.this.name
}

output "blob_url" {
  description = "URL of the uploaded application archive blob"
  value       = azurerm_storage_blob.app_archive.url
}

output "sas_token" {
  description = "SAS token for the blob container"
  value       = data.azurerm_storage_account_blob_container_sas.this.sas
  sensitive   = true
}
