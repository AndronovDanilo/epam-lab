variable "secret_provider_template_path" {
  type        = string
  description = "Path to the SecretProviderClass manifest template"
}

variable "deployment_template_path" {
  type        = string
  description = "Path to the Deployment manifest template"
}

variable "service_manifest_path" {
  type        = string
  description = "Path to the Service manifest file"
}

variable "aks_kv_access_identity_id" {
  type        = string
  description = "Client ID of the AKS Key Vault Secrets Provider identity"
}

variable "kv_name" {
  type        = string
  description = "Name of the Azure Key Vault"
}

variable "redis_url_secret_name" {
  type        = string
  description = "Key Vault secret name for Redis hostname"
}

variable "redis_password_secret_name" {
  type        = string
  description = "Key Vault secret name for Redis password"
}

variable "tenant_id" {
  type        = string
  description = "Azure AD tenant ID"
}

variable "acr_login_server" {
  type        = string
  description = "ACR login server URL"
}

variable "image_name" {
  type        = string
  description = "Application Docker image name"
}

variable "image_tag" {
  type        = string
  default     = "latest"
  description = "Application Docker image tag"
}
