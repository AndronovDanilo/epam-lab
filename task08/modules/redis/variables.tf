variable "name" {
  type        = string
  description = "Name of the Azure Cache for Redis"
}

variable "location" {
  type        = string
  description = "Azure region for the Redis cache"
}

variable "resource_group_name" {
  type        = string
  description = "Name of the resource group"
}

variable "capacity" {
  type        = number
  description = "Size of the Redis cache to deploy"
}

variable "family" {
  type        = string
  description = "SKU family of the Redis cache"
}

variable "sku_name" {
  type        = string
  description = "SKU name of the Redis cache"
}

variable "key_vault_id" {
  type        = string
  description = "Resource ID of the Key Vault where Redis secrets will be stored"
}

variable "redis_hostname_secret_name" {
  type        = string
  description = "Name of the Key Vault secret for the Redis hostname"
}

variable "redis_primary_key_secret_name" {
  type        = string
  description = "Name of the Key Vault secret for the Redis primary access key"
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Tags to apply to the Redis cache"
}
