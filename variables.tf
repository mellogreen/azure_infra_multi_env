# Core variables
variable "resource_group_name" {
  description = "Name of the resource group"
  type        = string
}

variable "location" {
  description = "Azure region where resources will be created"
  type        = string
}

# Networking variables
variable "vnet_name" {
  description = "Name of the Virtual Network"
  type        = string
}

variable "vnet_address_space" {
  description = "Address space for Virtual Network"
  type        = list(string)
}

variable "subnets" {
  description = "List of subnet configurations"
  type = list(object({
    name           = string
    address_prefix = string
    associate_nsg  = optional(bool, true)
  }))
}

variable "nsg_name" {
  description = "Name of the Network Security Group"
  type        = string
  default     = "default-nsg"
}

variable "nsg_security_rules" {
  description = "List of NSG security rules"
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
    description                     = optional(string)
  }))
  default = []
}

variable "create_firewall" {
  description = "Whether to create Azure Firewall"
  type        = bool
  default     = false
}

variable "firewall_subnet_prefix" {
  description = "CIDR prefix for Azure Firewall subnet"
  type        = string
  default     = "10.0.100.0/24"
}

# Storage variables
variable "storage_account_name" {
  description = "Name of the storage account"
  type        = string
}

# Compute variables
variable "vm_count" {
  description = "Number of VMs to create"
  type        = number
  default     = 1
}

variable "tags" {
  description = "Tags to apply to all resources"
  type        = map(string)
  default     = {}
}