module "networking" {
  source              = "../../modules/networking"

  # Core/location
  resource_group_name = var.resource_group_name
  location            = var.location

  # VNet
  vnet_name           = var.vnet_name
  address_space       = var.vnet_address_space

  # NSG
  nsg_name            = var.nsg_name
  nsg_security_rules  = var.nsg_security_rules

  # Subnets
  subnets             = var.subnets

  # Firewall
  firewall_subnet_prefix = var.firewall_subnet_prefix

  # Tags
  tags = var.tags
}

output "vnet_id" {
  value = module.networking.vnet_id
}

module "compute" {
  source              = "../modules/compute"
  resource_group_name = azurerm_resource_group.prod.name
  location            = azurerm_resource_group.prod.location
  vm_count            = var.vm_count
}

module "storage" {
  source               = "../modules/storage"
  resource_group_name  = azurerm_resource_group.prod.name
  location             = azurerm_resource_group.prod.location
  storage_account_name = var.storage_account_name
}