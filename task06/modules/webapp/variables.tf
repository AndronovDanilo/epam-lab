variable "resource_group_name" {
  type        = string
  description = "Resource Group name"
}

variable "location" {
  type        = string
  description = "Azure region"
}

variable "asp_name" {
  type        = string
  description = "App Service Plan name"
}

variable "asp_sku" {
  type        = string
  description = "App Service Plan SKU"
}

variable "app_name" {
  type        = string
  description = "Linux Web App name"
}

variable "app_dotnet_version" {
  type        = string
  description = ".NET version for the Linux Web App"
}

variable "connection_string_name" {
  type        = string
  description = "Name of the SQL connection string"
  default     = "DefaultConnection"
}

variable "sql_connection_string" {
  type        = string
  description = "ADO.NET SQL connection string"
  sensitive   = true
}

variable "tags" {
  type        = map(string)
  description = "Resource tags"
  default     = {}
}