output "fqdn" {
  description = "FQDN of App in Azure Container App"
  value       = azurerm_container_app.this.ingress[0].fqdn
}
