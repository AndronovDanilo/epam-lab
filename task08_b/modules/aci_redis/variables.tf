variable "name" {
  type        = string
  description = "Name of the Azure Container Group for Redis"
}

variable "location" {
  type        = string
  description = "Azure region where the Container Group will be created"
}

variable "resource_group_name" {
  type        = string
  description = "Name of the Resource Group"
}

variable "sku" {
  type        = string
  description = "SKU of the Azure Container Instance group"
}

variable "key_vault_id" {
  type        = string
  description = "ID of the Azure Key Vault to store Redis secrets"
}

variable "redis_hostname_secret_name" {
  type        = string
  description = "Key Vault secret name for Redis hostname"
}

variable "redis_password_secret_name" {
  type        = string
  description = "Key Vault secret name for Redis password"
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Tags to apply to the Container Group"
}
