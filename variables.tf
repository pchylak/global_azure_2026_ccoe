variable "resource_group" {
  type = object({
    location = string
    name     = string
  })
  description = "resource group where service plan will be created."
}

variable "app_service_plan_name" {
  type        = string
  description = "Resource name"
}

variable "sku_name" {
  type        = string
  description = "Product and skuname"
}

variable "tags" {
  type        = map(string)
  description = "resource tags"
}