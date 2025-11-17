
module "networking" {
  source              = "../../modules/networking"
  vnet_name           = "dev-vnet"
  address_space       = ["10.0.0.0/16"]
  location            = "eastus"
  resource_group_name = "rg-dev-networking"
  tags                = { env = "dev", owner = "network-team" }

  nsg_name = "dev-nsg"
  nsg_security_rules = [
    {
      name                            = "Allow-SSH"
      priority                        = 1001
      direction                       = "Inbound"
      access                          = "Allow"
      protocol                        = "Tcp"
      source_port_range               = "*"
      destination_port_range          = "22"
      source_address_prefix_cidr      = "10.0.0.0/8"
      destination_address_prefix_cidr = "*"
      description                     = "Allow SSH from internal"
    },
    {
      name                            = "Deny-Internet"
      priority                        = 4096
      direction                       = "Inbound"
      access                          = "Deny"
      protocol                        = "*"
      source_address_prefix_cidr      = "*"
      destination_address_prefix_cidr = "*"
    }
  ]

  subnets = [
    { name = "subnet-app", address_prefix = "10.0.1.0/24", associate_nsg = true },
    { name = "subnet-db", address_prefix = "10.0.2.0/24", associate_nsg = true }
  ]
}

output "vnet_id" {
  value = module.networking.vnet_id
}