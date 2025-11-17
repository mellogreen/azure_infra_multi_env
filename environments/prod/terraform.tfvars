resource_group_name    = "rg-prod-networking"
location               = "eastus2"
vnet_name              = "prod-vnet"
vnet_address_space     = ["10.1.0.0/16"]

subnets = [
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

nsg_name = "prod-nsg"

# explicit rules provided as literals to tfvars for prod
nsg_security_rules = [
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

create_firewall        = true
firewall_subnet_prefix = "10.1.254.0/24"

tags = {
  environment = "prod"
  owner       = "platform"
  cost_center = "IT-Prod"
}