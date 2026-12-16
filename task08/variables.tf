variable "location" {
  type = string
}

variable "name_prefix" {
  type = string
}

variable "student_email" {
  type = string
}

variable "git_repo_url" {
  type        = string
  description = "GitHub repository URL with branch and subfolder, e.g. https://github.com/user/repo.git#main:task08/application"
}

variable "git_pat" {
  type        = string
  sensitive   = true
  description = "GitHub Personal Access Token"
}

variable "redis_capacity" {
  type = number
}

variable "redis_sku" {
  type = string
}

variable "redis_sku_family" {
  type = string
}

variable "keyvault_sku" {
  type = string
}

variable "redis_primary_key_secret_name" {
  type = string
}

variable "redis_hostname_secret_name" {
  type = string
}

variable "acr_sku" {
  type = string
}

variable "image_name" {
  type = string
}

variable "image_tag" {
  type    = string
  default = "latest"
}

variable "aci_sku" {
  type = string
}

variable "aks_node_pool_name" {
  type = string
}

variable "aks_node_pool_count" {
  type = number
}

variable "aks_node_pool_size" {
  type = string
}

variable "aks_node_pool_disk_type" {
  type = string
}

