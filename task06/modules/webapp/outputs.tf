output "app_hostname" {
  description = "Linux Web App default hostname"
  value       = azurerm_linux_web_app.this.default_hostname
}