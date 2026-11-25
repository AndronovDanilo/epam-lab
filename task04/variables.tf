variable "location" {
  type        = string
  description = "Azure region for resources"
  default     = "East US"
}

variable "rg_name" {
  type        = string
  description = "Resource Group name"
}

variable "vnet_name" {
  type        = string
  description = "Virtual Network name"
}

variable "subnet_name" {
  type        = string
  description = "Subnet name"
}

variable "nic_name" {
  type        = string
  description = "Network Interface name"
}

variable "nsg_name" {
  type        = string
  description = "Network Security Group name"
}

variable "nsg_rule_http" {
  type        = string
  description = "NSG inbound HTTP rule name"
}

variable "nsg_rule_ssh" {
  type        = string
  description = "NSG inbound SSH rule name"
}

variable "public_ip" {
  type        = string
  description = "Public IP name"
}

variable "domain_name_label" {
  type        = string
  description = "DNS name label for Public IP"
}

variable "vm_name" {
  type        = string
  description = "Virtual Machine name"
}

variable "vm_os_version" {
  type        = string
  description = "VM OS image SKU/version"
}

variable "vm_SKU" {
  type        = string
  description = "Virtual Machine size (SKU)"
}

variable "vm_username" {
  type        = string
  description = "Admin username for the Virtual Machine"
  default     = "azureuser"
}

variable "vm_password" {
  type        = string
  description = "Admin password for the Virtual Machine"
  sensitive   = true
}

variable "student_email" {
  type        = string
  description = "Creator tag value"
}

variable "nic_ip_configuration_name" {
  type        = string
  description = "Name of the NIC IP configuration"
  default     = "internal"
}