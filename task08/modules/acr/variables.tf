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

variable "image_name" {
  type = string
}

variable "image_tag" {
  type    = string
  default = "latest"
}

variable "context_path" {
  type = string
}

variable "git_pat" {
  type      = string
  sensitive = true
}

variable "tags" {
  type    = map(string)
  default = {}
}
