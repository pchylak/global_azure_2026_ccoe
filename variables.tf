variable "sql_server_name" {
  type        = string
  description = "SQL server name"
}

variable "resource_group" {
  type = object({
    location = string
    name     = string
  })
  description = "Resource group name and location."
}

variable "sql_server_admin" {
  type        = string
  description = "SQL server admin username"
}

variable "sql_server_version" {
  type        = string
  description = "SQL server version number"
}

variable "databases" {
  type = list(object({
    name                 = string
    size                 = string
    sku                  = string
    storage_account_type = string
    collation            = string
  }))
  description = "List of database names, editions and sku to create within server."
  default     = []
}

variable "public_network_access" {
  type        = bool
  default     = true
  description = "sql database public access"
}