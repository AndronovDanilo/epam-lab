variable "name" {
  type        = string
  description = "App Service Plan name"
}

variable "resource_group_name" {
  type        = string
  description = "Resource Group name"
}

variable "location" {
  type        = string
  description = "Azure region"
}

variable "sku_name" {
  type        = string
  description = "SKU name for App Service Plan"
}

variable "worker_count" {
  type        = number
  description = "Number of workers (instances)"
}

variable "tags" {
  type        = map(string)
  description = "Resource tags"
  default     = {}
}