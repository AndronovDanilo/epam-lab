variable "name" {
  type        = string
  description = "Name of the Azure Container Instance group"
}

variable "location" {
  type        = string
  description = "Azure region for the container group"
}

variable "resource_group_name" {
  type        = string
  description = "Name of the resource group"
}

variable "sku" {
  type        = string
  description = "SKU of the Azure Container Instance group"
}

variable "acr_login_server" {
  type        = string
  description = "Login server URL of the Azure Container Registry"
}

variable "acr_admin_username" {
  type        = string
  description = "Admin username for the Azure Container Registry"
}

variable "acr_admin_password" {
  type        = string
  sensitive   = true
  description = "Admin password for the Azure Container Registry"
}

variable "image_name" {
  type        = string
  description = "Name of the container image to run"
}

variable "image_tag" {
  type        = string
  default     = "latest"
  description = "Tag of the container image to run"
}

variable "redis_url" {
  type        = string
  sensitive   = true
  description = "Hostname of the Redis cache"
}

variable "redis_pwd" {
  type        = string
  sensitive   = true
  description = "Primary access key for the Redis cache"
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Tags to apply to the container group"
}
