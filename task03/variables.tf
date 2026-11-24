variable "location" {
  type        = string
  description = "Azure region for resources"
  default     = "East US"
}

variable "rg_name" {
  type        = string
  description = "Resource Group name"
}

variable "storageaccount_name" {
  type        = string
  description = "Storage Account name (must be globally unique, lowercase, 3-24 chars)"
}

variable "vnet_name" {
  type        = string
  description = "Virtual Network name"
}

variable "subnet1_name" {
  type        = string
  description = "First Subnet name"
}

variable "subnet2_name" {
  type        = string
  description = "Second Subnet name"
}

variable "student_email" {
  type        = string
  description = "Creator tag value"
}
