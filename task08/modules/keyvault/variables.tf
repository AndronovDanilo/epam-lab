variable "name" {
  type        = string
  description = "Name of the Azure Key Vault"
}

variable "location" {
  type        = string
  description = "Azure region for the Key Vault"
}

variable "resource_group_name" {
  type        = string
  description = "Name of the resource group"
}

variable "sku_name" {
  type        = string
  description = "SKU name of the Azure Key Vault"
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Tags to apply to the Key Vault"
}
