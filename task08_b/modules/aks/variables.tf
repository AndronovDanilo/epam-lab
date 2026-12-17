variable "name" {
  type        = string
  description = "Name of the AKS cluster"
}

variable "location" {
  type        = string
  description = "Azure region where AKS will be created"
}

variable "resource_group_name" {
  type        = string
  description = "Name of the Resource Group"
}

variable "node_pool_name" {
  type        = string
  description = "Name of the default node pool"
}

variable "node_pool_count" {
  type        = number
  description = "Number of nodes in the default node pool"
}

variable "node_pool_size" {
  type        = string
  description = "VM size for nodes in the default node pool"
}

variable "node_pool_disk_type" {
  type        = string
  description = "OS disk type for nodes in the default node pool"
}

variable "acr_id" {
  type        = string
  description = "ID of the Azure Container Registry"
}

variable "key_vault_id" {
  type        = string
  description = "ID of the Azure Key Vault"
}

variable "tenant_id" {
  type        = string
  description = "Azure AD tenant ID"
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Tags to apply to the AKS cluster"
}
