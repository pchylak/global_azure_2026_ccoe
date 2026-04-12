variable "name" {
  type        = string
  description = "Managed identity name."
}

variable "resource_group" {
  type = object({
    location = string
    name     = string
  })
  description = "Resource group name and location."
}

variable "permissions" {
  type = list(object({
    scope                            = string
    role_name                        = string
    skip_service_principal_aad_check = optional(bool, false)
  }))
  description = "Defines a list of role names and scopes to assign to the managed identity."
  default     = []
}

variable "tags" {
  type        = map(string)
  description = "Defines additional, custom values used during tagging resources."
  default     = {}
}

