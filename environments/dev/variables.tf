variable "resource_group_name" {
  description = "Name of the resource group for dev environment"
  type        = string
  default     = "rg-dev"
}

variable "location" {
  description = "Azure region for dev environment"
  type        = string
  default     = "eastus"
}

variable "vnet_name" {
  description = "Name of the Virtual Network for dev environment"
  type        = string
  default     = "vnet-dev"
}

variable "vnet_address_space" {
  description = "Address space for dev Virtual Network"
  type        = list(string)
  default     = ["10.0.0.0/16"]
}

variable "subnets" {
  description = "Subnet configurations for dev environment"
  type = list(object({
    name           = string
    address_prefix = string
    associate_nsg  = optional(bool, true)
  }))
  default = [
    {
      name           = "subnet-app"
      address_prefix = "10.0.1.0/24"
      associate_nsg  = true
    }
  ]
}

variable "storage_account_name" {
  description = "Name of the storage account for dev environment"
  type        = string
  default     = "devstorageacc"
}

variable "vm_count" {
  description = "Number of VMs to create in dev environment"
  type        = number
  default     = 1
}

variable "tags" {
  description = "Tags for dev environment"
  type        = map(string)
  default = {
    environment = "dev"
    managed_by  = "terraform"
  }
}

variable "firewall_subnet_prefix" {
  type        = string
  description = "CIDR prefix for the firewall subnet"
}