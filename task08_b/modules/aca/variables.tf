variable "name" {
  type        = string
  description = "Name of the Azure Container App"
}

variable "env_name" {
  type        = string
  description = "Name of the Azure Container App Environment"
}

variable "location" {
  type        = string
  description = "Azure region where ACA resources will be created"
}

variable "resource_group_name" {
  type        = string
  description = "Name of the Resource Group"
}

variable "env_workload_profile_type" {
  type        = string
  description = "Workload profile type for the Container App Environment"
}

variable "workload_profile_type" {
  type        = string
  description = "Workload profile type for the Container App"
}

variable "acr_id" {
  type        = string
  description = "ID of the Azure Container Registry"
}

variable "acr_login_server" {
  type        = string
  description = "Login server URL of the Azure Container Registry"
}

variable "image_name" {
  type        = string
  description = "Name of the Docker image"
}

variable "image_tag" {
  type        = string
  default     = "latest"
  description = "Tag of the Docker image"
}

variable "key_vault_id" {
  type        = string
  description = "ID of the Azure Key Vault"
}

variable "tenant_id" {
  type        = string
  description = "Azure AD tenant ID"
}

variable "redis_hostname_secret_id" {
  type        = string
  description = "Key Vault secret ID for Redis hostname"
}

variable "redis_password_secret_id" {
  type        = string
  description = "Key Vault secret ID for Redis password"
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Tags to apply to ACA and ACA Environment"
}
