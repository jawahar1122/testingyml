variable "rgs" {
  type = map(object(
    {
      name       = string
      location   = string
      managed_by = optional(string)
      tags       = optional(map(string))
    }
  ))
}


variable "stgs" {
  type = map(object({

    name                     = string
    resource_group_name      = string
    location                 = string
    account_tier             = string
    account_replication_type = string

    tags = optional(map(string))

  }))
}


variable "networks" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    address_space       = list(string)
    tags                = optional(map(string))
    subnets = optional(list(object({

      name             = string
      address_prefixes = list(string)
    })), [])
  }))
}

variable "public_ips" {
  description = "Map of Public IP configurations"
  type = map(object({
    name                    = string
    resource_group_name     = string
    location                = string
    allocation_method       = string # Static / Dynamic
    tags                    = optional(map(string), {})
  }))
}


variable "sql_server_name" {}
variable "rg_name" {}
variable "location" {}
variable "admin_username" {}
variable "admin_password" {
  sensitive = true
}
