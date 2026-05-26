variable "origin_type" {
  description = "Origin type (s3, mediastore, lambda, mediapackagev2)"
  type        = string
  default     = "s3"
  validation {
    condition     = contains(["s3", "mediastore", "lambda", "mediapackagev2"], var.origin_type)
    error_message = "origin_type must be s3, mediastore, lambda, or mediapackagev2."
  }
}

variable "signing_behavior" {
  description = "Signing behavior (always, never, no-override)"
  type        = string
  default     = "always"
  validation {
    condition     = contains(["always", "never", "no-override"], var.signing_behavior)
    error_message = "signing_behavior must be always, never, or no-override."
  }
}

variable "description" {
  description = "Description of the OAC"
  type        = string
  default     = null
}
