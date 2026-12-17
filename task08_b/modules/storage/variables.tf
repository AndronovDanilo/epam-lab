variable "name" {
  type        = string
  description = "Name of the Storage Account"
}

variable "location" {
  type        = string
  description = "Azure region where the Storage Account will be created"
}

variable "resource_group_name" {
  type        = string
  description = "Name of the Resource Group"
}

variable "replication_type" {
  type        = string
  description = "Account replication type for the Storage Account"
}

variable "container_name" {
  type        = string
  description = "Name of the Blob Container"
}

variable "blob_name" {
  type        = string
  default     = "app.tar.gz"
  description = "Name of the archive blob in the container"
}

variable "source_dir" {
  type        = string
  description = "Path to the application directory to archive"
}

variable "archive_output_path" {
  type        = string
  description = "Output path for the generated tar.gz archive"
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Tags to apply to the Storage Account"
}
