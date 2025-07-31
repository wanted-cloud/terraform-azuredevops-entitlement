variable "identity" {
  description = "The user, service principal, or group to assign the entitlement to."
  type = object({
    type           = optional(string, "group")
    display_name   = optional(string, "")
    principal_name = optional(string, "")
    origin_id      = optional(string, "")
    origin         = optional(string, "aad")
  })
  default = {}
}

variable "account_license_type" {
  description = "The type of license to assign to the user or group. Possible values are 'express', 'stakeholder', 'basic', 'advanced', 'visualstudioenterprise'."
  type        = string
  default     = "basic"
}

variable "licensing_source" {
  description = "The source of the licensing (e.g. Account. MSDN etc.)."
  type        = string
  default     = "auto"
}