variable "resource_group" {
  type = object({
    location = string
    name     = string
  })
  description = "Resource group name and location."
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Map of tags which will be added to created resources."
}

variable "retention_in_days" {
  type        = number
  default     = 30
  description = "The retention period for the logs in days."
}

variable "log_analytics_name" {
  type        = string
  description = "The name of the Log Analytics workspace."
}

variable "application_insights_name" {
  type        = string
  description = "The name of the Application Insights instance."
}