variable "name" {
  type        = string
  description = "Name of the AKS cluster"
}

variable "location" {
  type        = string
  description = "Azure region for the AKS cluster"
}

variable "resource_group_name" {
  type        = string
  description = "Name of the resource group"
}

variable "node_pool_name" {
  type        = string
  description = "Name of the default AKS node pool"
}

variable "node_pool_count" {
  type        = number
  description = "Number of nodes in the default AKS node pool"
}

variable "node_pool_size" {
  type        = string
  description = "VM size for nodes in the default AKS node pool"
}

variable "node_pool_disk_type" {
  type        = string
  description = "OS disk type for nodes in the default AKS node pool"
}

variable "acr_id" {
  type        = string
  description = "Resource ID of the Azure Container Registry for AcrPull role assignment"
}

variable "key_vault_id" {
  type        = string
  description = "Resource ID of the Azure Key Vault for AKS access policy"
}

variable "tenant_id" {
  type        = string
  description = "Azure AD tenant ID for Key Vault access policy"
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Tags to apply to the AKS cluster"
}
