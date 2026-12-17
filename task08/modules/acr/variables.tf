variable "name" {
  type        = string
  description = "Name of the Azure Container Registry"
}

variable "location" {
  type        = string
  description = "Azure region for the container registry"
}

variable "resource_group_name" {
  type        = string
  description = "Name of the resource group"
}

variable "sku" {
  type        = string
  description = "SKU tier of the Azure Container Registry"
}

variable "image_name" {
  type        = string
  description = "Name of the container image to build"
}

variable "image_tag" {
  type        = string
  default     = "latest"
  description = "Tag of the container image to build"
}

variable "context_path" {
  type        = string
  description = "Git repository context path for the ACR build task"
}

variable "git_pat" {
  type        = string
  sensitive   = true
  default     = null
  description = "GitHub Personal Access Token for accessing the build context"
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Tags to apply to the container registry"
}
