variable "location" {
  type        = string
  description = "Azure region where resources will be deployed"
}

variable "name_prefix" {
  type        = string
  description = "Prefix used for naming Azure resources"
}

variable "student_email" {
  type        = string
  description = "Student email address used for resource tagging"
}

variable "git_repo_url" {
  type        = string
  description = "GitHub repository URL with branch and subfolder, e.g. https://github.com/user/repo.git#main:task08/application"
}

variable "git_pat" {
  type        = string
  sensitive   = true
  default     = null
  description = "GitHub Personal Access Token"
}

variable "redis_capacity" {
  type        = number
  description = "Size of the Redis cache to deploy"
}

variable "redis_sku" {
  type        = string
  description = "SKU name of the Azure Cache for Redis"
}

variable "redis_sku_family" {
  type        = string
  description = "SKU family of the Azure Cache for Redis"
}

variable "keyvault_sku" {
  type        = string
  description = "SKU name of the Azure Key Vault"
}

variable "redis_primary_key_secret_name" {
  type        = string
  description = "Key Vault secret name for storing the Redis primary access key"
}

variable "redis_hostname_secret_name" {
  type        = string
  description = "Key Vault secret name for storing the Redis hostname"
}

variable "acr_sku" {
  type        = string
  description = "SKU tier of the Azure Container Registry"
}

variable "image_name" {
  type        = string
  description = "Name of the application container image"
}

variable "image_tag" {
  type        = string
  default     = "latest"
  description = "Tag of the application container image"
}

variable "aci_sku" {
  type        = string
  description = "SKU of the Azure Container Instance group"
}

variable "aks_node_pool_name" {
  type        = string
  description = "Name of the default AKS node pool"
}

variable "aks_node_pool_count" {
  type        = number
  description = "Number of nodes in the default AKS node pool"
}

variable "aks_node_pool_size" {
  type        = string
  description = "VM size for nodes in the default AKS node pool"
}

variable "aks_node_pool_disk_type" {
  type        = string
  description = "OS disk type for nodes in the default AKS node pool"
}
