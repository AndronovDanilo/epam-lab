variable "resource_group_name" {
  type        = string
  description = "Resource Group name"
}

variable "location" {
  type        = string
  description = "Azure region"
}

variable "sql_server_name" {
  type        = string
  description = "Azure SQL Server name"
}

variable "sql_db_name" {
  type        = string
  description = "Azure SQL Database name"
}

variable "sql_sku" {
  type        = string
  description = "SQL Database service model (SKU)"
}

variable "sql_admin_username" {
  type        = string
  description = "SQL Server administrator login"
}

variable "sql_fwr_name" {
  type        = string
  description = "SQL Server firewall rule name for allowed IP"
}

variable "sql_fwr_azure_name" {
  type        = string
  description = "SQL Server firewall rule name for Azure services"
  default     = "allow-azure-services"
}

variable "allowed_ip_address" {
  type        = string
  description = "Allowed IP address for SQL Server firewall"
}

variable "key_vault_id" {
  type        = string
  description = "ID of the existing Azure Key Vault"
}

variable "sql_admin_secret_name" {
  type        = string
  description = "Key Vault secret name for SQL admin username"
}

variable "sql_admin_secret_password" {
  type        = string
  description = "Key Vault secret name for SQL admin password"
}

variable "tags" {
  type        = map(string)
  description = "Resource tags"
  default     = {}
}