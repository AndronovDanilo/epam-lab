variable "location" {
  type        = string
  description = "Azure region"
}

variable "name_prefix" {
  type        = string
  description = "Prefix for resource names"
}

variable "kv_rg_name" {
  type        = string
  description = "Existing Key Vault Resource Group name"
}

variable "kv_name" {
  type        = string
  description = "Existing Key Vault name"
}

variable "sql_admin_username" {
  type        = string
  description = "SQL Server admin username"
  default     = "sqladminuser"
}

variable "sql_admin_secret_name" {
  type        = string
  description = "Key Vault secret name for SQL admin username"
}

variable "sql_admin_secret_password" {
  type        = string
  description = "Key Vault secret name for SQL admin password"
}

variable "sql_sku" {
  type        = string
  description = "SQL Database SKU"
}

variable "sql_fwr_name" {
  type        = string
  description = "SQL Server firewall rule name"
}

variable "allowed_ip_address" {
  type        = string
  description = "Allowed IP address for SQL Server firewall"
}

variable "asp_sku" {
  type        = string
  description = "App Service Plan SKU"
}

variable "app_dotnet_version" {
  type        = string
  description = "Web App .NET version"
}

variable "student_email" {
  type        = string
  description = "Creator tag value"
}