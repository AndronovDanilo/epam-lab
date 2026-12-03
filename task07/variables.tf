variable "location" {
  type        = string
  description = "Azure region"
}

variable "rg_name" {
  type        = string
  description = "Resource Group name"
}

variable "rg_id" {
  type        = string
  description = "Resource Group ID for import"
}

variable "sa_name" {
  type        = string
  description = "Storage Account name"
}

variable "sa_id" {
  type        = string
  description = "Storage Account ID for import"
}

variable "blob_file" {
  type        = string
  description = "Filename in Storage Account"
}

variable "fd_profile_name" {
  type        = string
  description = "CDN Front Door profile name"
}

variable "fd_profile_sku" {
  type        = string
  description = "CDN Front Door profile SKU"
}

variable "fd_endpoint_name" {
  type        = string
  description = "CDN Front Door endpoint name"
}

variable "fd_origin_group_name" {
  type        = string
  description = "CDN Front Door origin group name"
}

variable "fd_origin_name" {
  type        = string
  description = "CDN Front Door origin name"
}

variable "fd_route_name" {
  type        = string
  description = "CDN Front Door route name"
}