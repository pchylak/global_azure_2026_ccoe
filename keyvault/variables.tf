variable "project_name" {
  type        = string
  description = "Project name."
}

variable "environment" {
  type = object({
    name   = string
    number = number
  })
  description = "Environment name and number."
}

variable "resource_group" {
  type = object({
    location = string
    name     = string
  })
  description = "Resource group where keyvault resource will be created."
}

variable "keyvault_name" {
  type        = string
  description = "Name of the keyvault. If not provided, name will be generated using project name and environment number."
}

variable "secrets" {
  type = list(object({
    name  = string
    value = string
  }))
  default     = []
  description = "Key value pairs of keyvault secrets to add."
}

variable "keys" {
  type = list(object({
    name       = string
    type       = optional(string, "RSA-HSM")
    size       = optional(number, 2048)
    expires_in = optional(string)
  }))
  default     = []
  description = <<EOT
    List of objects consists of keys to create within Key Vault. Following attributes are supported:
    * `name` - key name
    * `type` - key type
    * `size` - RSA key size
    * `expires_in` - defines when key will expire (in hours)"
  EOT

  validation {
    condition = alltrue([
      for key in var.keys : contains(["RSA", "RSA-HSM"], key.type)
    ])
    error_message = "Invalid key type. Valid values: RSA, RSA-HSM."
  }
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Tags to be added to created resources"
}

variable "network_acls" {
  type = object({
    default_action             = optional(string, "Deny")
    bypass                     = optional(string, "None")
    virtual_network_subnet_ids = optional(list(string), [])
    ip_rules                   = optional(list(string), [])
  })
  description = "Subnets and IP ranges that are allowed to access resource."
}

variable "permissions" {
  type = list(object({
    principal_id                     = string
    role_definition_name             = string
    skip_service_principal_aad_check = optional(bool, false)
  }))
  default     = []
  description = "Keyvault permissions to be assigned for given principal id."
}

variable "soft_delete_retention_days" {
  type        = number
  description = "number of soft delete retention"
  default     = 15
}

variable "sku" {
  type        = string
  description = "sku of keyvault"
  default     = "standard"
}
