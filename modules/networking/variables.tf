variable "vnet_name" {
  type = string
}
variable "address_space" {
  type = list(string)
}
variable "location" {
  type = string
}
variable "resource_group_name" {
  type = string
}
variable "tags" {
  type    = map(string)
  default = {}
}
variable "nsg_name" {
  type    = string
  default = "nsg-default"
}
variable "nsg_security_rules" {
  type = list(object({
    name                            = string
    priority                        = number
    direction                       = string
    access                          = string
    protocol                        = string
    source_port_range               = optional(string, "*")
    destination_port_range          = optional(string, "*")
    source_address_prefix_cidr      = optional(string, "*")
    destination_address_prefix_cidr = optional(string, "*")
    description                     = optional(string, null)
  }))
  default = []
}
variable "subnets" {
  type = list(object({
    name              = string
    address_prefix    = optional(string)
    address_prefixes  = optional(list(string))
    associate_nsg     = optional(bool, true)
    service_endpoints = optional(list(string))
    delegations = optional(list(object({
      name = string
    })))
  }))
  default = []
}
variable "firewall_subnet_prefix" {
  type    = string
  default = "10.0.100.0/24"
}

