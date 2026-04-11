variable "resource_group" {
  type = object({
    location = string
    name     = string
  })
}

variable "app_service_plan_name" {
  type        = string
  description = "Resource name"
}

variable "sku_name" {
  type        = string
  description = "Product name"
}

variable "tags" {
  type        = map(string)
  description = "resource tags"
}