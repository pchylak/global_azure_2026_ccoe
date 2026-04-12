variable "resource_group" {
  type = object({
    location = string
    name     = string
  })
}

variable "app_service_plan_id" {
  type = string
}

variable "app_service_name" {
  type        = string
  description = "Name application service"
}

variable "identity_id" {
  type        = string
  description = "User managed identity id"
}

variable "app_settings" {
  type = map(any)
}

variable "health_check_path" {
  type    = string
  default = "/status"
}

variable "health_check_eviction_time_in_min" {
  type    = number
  default = 5
}

variable "ftps" {
  type        = string
  default     = "Disabled"
  description = "Controls if ftps will be enabled on app service"
}

variable "always_on" {
  type        = bool
  default     = true
  description = "Indicates whether the app service is always on."
}

variable "https_only" {
  type        = bool
  default     = true
  description = "Indicates whether the app service only accepts HTTPS traffic."
}

variable "identity_client_id" {
  type        = string
  description = "User managed identity client id"
}

variable "http2_enabled" {
  type        = bool
  default     = true
  description = "Indicates whether the app service has HTTP2 enabled."
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Map of tags which will be added to created resources."
}