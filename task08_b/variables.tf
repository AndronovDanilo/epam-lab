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

variable "redis_aci_sku" {
  type        = string
  description = "SKU of the Azure Container Instance group for Redis"
}

variable "sa_replication_type" {
  type        = string
  description = "Account replication type for the Storage Account"
}

variable "sa_container_name" {
  type        = string
  description = "Name of the Storage Account container"
}

variable "keyvault_sku" {
  type        = string
  description = "SKU name of the Azure Key Vault"
}

variable "redis_password_secret_name" {
  type        = string
  description = "Key Vault secret name for Redis password"
}

variable "redis_hostname_secret_name" {
  type        = string
  description = "Key Vault secret name for Redis hostname"
}

variable "acr_sku" {
  type        = string
  description = "SKU tier of the Azure Container Registry"
}

variable "image_name" {
  type        = string
  description = "Name of the application Docker image"
}

variable "image_tag" {
  type        = string
  default     = "latest"
  description = "Tag of the application Docker image"
}

variable "aca_env_workload_profile_type" {
  type        = string
  description = "Workload profile type for the Azure Container App Environment"
}

variable "aca_workload_profile_type" {
  type        = string
  description = "Workload profile type for the Azure Container App"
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
