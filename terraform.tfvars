resource_group_name  = "my-resource-group"
location             = "East US"
vnet_name            = "myVNet"
vnet_address_space   = ["10.0.0.0/16"]
storage_account_name = "mystorageaccount"
vm_count             = 1

subnets = [
  {
    name           = "subnet-app"
    address_prefix = "10.0.1.0/24"
    associate_nsg  = true
  },
  {
    name           = "subnet-db"
    address_prefix = "10.0.2.0/24"
    associate_nsg  = true
  }
]

tags = {
  environment = "prod"
  managed_by  = "terraform"
}

create_firewall        = true
firewall_subnet_prefix = "10.0.100.0/24"