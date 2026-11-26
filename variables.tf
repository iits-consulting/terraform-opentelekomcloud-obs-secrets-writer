variable "bucket_name" {
  type        = string
  description = "Bucket name to read secrets from. Make sure the provider for this module has tennant_name=<region> set"
}

variable "create_bucket" {
  type        = bool
  description = "Create a new bucket or use an existing one. Default: true"
  default     = true
}

variable "enable_versioning" {
  type        = bool
  description = "Disable the versioning for the bucket. Default: true"
  default     = true
}

variable "secrets" {
  type      = map(any)
  sensitive = true
}

variable "bucket_object_key" {
  type = string
}

variable "tags" {
  type    = map(string)
  default = null
}

variable "kms_key_rotation_interval" {
  type        = number
  description = "Rotation interval in days (30-365) for the KMS key created by this module. Setting a value enables automatic key rotation. null turns rotation off, also on a key where it was enabled outside of Terraform. (default: null)"
  default     = null
  validation {
    condition     = var.kms_key_rotation_interval == null ? true : var.kms_key_rotation_interval >= 30 && var.kms_key_rotation_interval <= 365
    error_message = "kms_key_rotation_interval not in range 30 <= x <= 365"
  }
}
