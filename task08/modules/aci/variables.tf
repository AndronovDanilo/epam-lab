variable "name" {
  type = string
}

variable "location" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "sku" {
  type = string
}

variable "acr_login_server" {
  type = string
}

variable "acr_admin_username" {
  type = string
}

variable "acr_admin_password" {
  type      = string
  sensitive = true
}

variable "image_name" {
  type = string
}

variable "image_tag" {
  type    = string
  default = "latest"
}

variable "redis_url" {
  type      = string
  sensitive = true
}

variable "redis_pwd" {
  type      = string
  sensitive = true
}

variable "tags" {
  type    = map(string)
  default = {}
}
