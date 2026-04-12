variable "resource_group" {
  type = object({
    location = string
    name     = string
  })
  description = "Resource group object with name and location properties"
}

variable "app_service_plan_id" {
  type        = string
  description = "App Service plan ID"
}

variable "app_service_name" {
  type        = string
  description = "Name of the App Service"
}

variable "identity_id" {
  type        = string
  description = "User managed identity id"
}

variable "app_settings" {
  type        = map(any)
  description = "App Service settings map"
}

variable "health_check_path" {
  type        = string
  default     = "/status"
  description = "Health check path for the App Service"
}

variable "health_check_eviction_time_in_min" {
  type        = number
  default     = 5
  description = "Health check eviction time in minutes"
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