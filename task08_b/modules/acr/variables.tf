variable "name" {
  type        = string
  description = "Name of the Azure Container Registry"
}

variable "location" {
  type        = string
  description = "Azure region where ACR will be created"
}

variable "resource_group_name" {
  type        = string
  description = "Name of the Resource Group"
}

variable "sku" {
  type        = string
  description = "SKU tier of the Azure Container Registry"
}

variable "image_name" {
  type        = string
  description = "Name of the Docker image to build"
}

variable "image_tag" {
  type        = string
  default     = "latest"
  description = "Tag of the Docker image to build"
}

variable "context_path" {
  type        = string
  description = "Blob URL of the archived application context"
}

variable "context_access_token" {
  type        = string
  sensitive   = true
  description = "SAS token for accessing the archived application blob"
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Tags to apply to the Azure Container Registry"
}
