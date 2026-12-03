variable "student_email" {
  type        = string
  description = "Creator tag value"
}

variable "allowed_ip_address" {
  type        = string
  description = "Verification agent IP address"
}

variable "app_allow_ip_rule" {
  type        = string
  description = "Access restriction allow IP rule name"
}

variable "app_allow_tag_rule" {
  type        = string
  description = "Access restriction allow TM service tag rule name"
}

variable "resource_groups" {
  type = map(object({
    name     = string
    location = string
  }))
  description = "Map of Resource Groups"
}

variable "app_service_plans" {
  type = map(object({
    name         = string
    rg_key       = string
    sku_name     = string
    worker_count = number
  }))
  description = "Map of App Service Plans"
}

variable "app_services" {
  type = map(object({
    name    = string
    rg_key  = string
    asp_key = string
  }))
  description = "Map of Windows Web Apps"
}

variable "traffic_manager" {
  type = object({
    name           = string
    rg_key         = string
    routing_method = string
  })
  description = "Traffic Manager configuration"
}
