variable "resource_group_name" {
  type        = string
  description = "Resource Group name"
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

variable "origin_host_name" {
  type        = string
  description = "Primary blob host of the Storage Account"
}