variable "resource_group_name" {
  description = "Resource group for prod environment"
  type        = string
  default     = "rg-prod-networking"
}

variable "location" {
  description = "Azure region for prod environment"
  type        = string
  default     = "eastus2"
}

variable "vnet_name" {
  description = "Virtual Network name for prod"
  type        = string
  default     = "prod-vnet"
}

variable "vnet_address_space" {
  description = "VNet address space (CIDR list)"
  type        = list(string)
  default     = ["10.1.0.0/16"]
}

variable "subnets" {
  description = "List of subnets for prod"
  type = list(object({
    name           = string
    address_prefix = optional(string)
    address_prefixes = optional(list(string))
    associate_nsg  = optional(bool, true)
  }))
  default = [
    {
      name           = "subnet-app"
      address_prefix = "10.1.1.0/24"
      associate_nsg  = true
    },
    {
      name           = "subnet-db"
      address_prefix = "10.1.2.0/24"
      associate_nsg  = true
    },
    {
      name           = "subnet-mgmt"
      address_prefix = "10.1.3.0/24"
      associate_nsg  = true
    }
  ]
}

variable "nsg_name" {
  description = "Network Security Group name for prod"
  type        = string
  default     = "prod-nsg"
}

variable "nsg_security_rules" {
  description = "NSG rules for prod (ordered priorities)"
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
  default = [
    {
      name                            = "Allow-Management"
      priority                        = 1000
      direction                       = "Inbound"
      access                          = "Allow"
      protocol                        = "Tcp"
      source_port_range               = "*"
      destination_port_range          = "22"
      source_address_prefix_cidr      = "10.0.0.0/8"
      destination_address_prefix_cidr = "*"
      description                     = "Allow management from corp"
    },
    {
      name                            = "Deny-Internet-In"
      priority                        = 4096
      direction                       = "Inbound"
      access                          = "Deny"
      protocol                        = "*"
      source_address_prefix_cidr      = "*"
      destination_address_prefix_cidr = "*"
      description                     = "Block remaining inbound internet"
    }
  ]
}

variable "create_firewall" {
  description = "Create Azure Firewall in prod"
  type        = bool
  default     = true
}

variable "firewall_subnet_prefix" {
  description = "CIDR for AzureFirewallSubnet (must be within vnet)"
  type        = string
  default     = "10.1.254.0/24"
}

variable "tags" {
  description = "Tags applied to prod resources"
  type        = map(string)
  default     = {
    environment = "prod"
    owner       = "platform"
    cost_center = "IT-Prod"
  }
}