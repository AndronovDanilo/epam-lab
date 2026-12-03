variable "name" {
  type        = string
  description = "Traffic Manager profile name"
}

variable "resource_group_name" {
  type        = string
  description = "Resource Group name"
}

variable "traffic_routing_method" {
  type        = string
  description = "Traffic routing method"
}

variable "endpoints" {
  type        = map(string)
  description = "Map of endpoint names to target App Service resource IDs"
}

variable "tags" {
  type        = map(string)
  description = "Resource tags"
  default     = {}
}