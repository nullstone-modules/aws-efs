variable "enable_backups" {
  type        = bool
  default     = false
  description = "bool ||| Enroll the file system in AWS Backup's automatic plan (aws/efs/automatic-backup-plan): daily backups kept 35 days."
}

variable "enforce_tls" {
  type        = bool
  default     = false
  description = "bool ||| Attach a file system policy that denies any access not using TLS. Clients must mount with TLS (e.g. efs-utils `-o tls`; the EFS CSI driver does this by default)."
}

variable "transition_to_ia" {
  type        = number
  default     = 0
  description = "number ||| Move files not accessed for this many days to the Infrequent Access (IA) storage class. 0 disables the lifecycle policy. Valid values: 1, 7, 14, 30, 60, 90, 180, 270, 365."

  validation {
    condition     = contains([0, 1, 7, 14, 30, 60, 90, 180, 270, 365], var.transition_to_ia)
    error_message = "transition_to_ia must be one of 0, 1, 7, 14, 30, 60, 90, 180, 270, 365."
  }
}

variable "transition_to_primary_storage_class" {
  type        = bool
  default     = true
  description = "bool ||| Move a file in IA back to the Standard storage class on its first access. Only applies when transition_to_ia is set."
}
