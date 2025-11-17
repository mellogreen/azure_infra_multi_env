# Networking outputs
output "networking_vnet_id" {
  description = "ID of the Virtual Network"
  value       = module.networking.vnet_id
}

output "subnet_ids" {
  description = "Map of subnet names to IDs"
  value       = module.networking.subnet_ids
}

output "nsg_id" {
  description = "ID of the Network Security Group"
  value       = module.networking.nsg_id
}

output "nsg_rule_ids" {
  description = "Map of NSG rule names to IDs"
  value       = module.networking.nsg_rule_ids
}

output "firewall_id" {
  description = "ID of the Azure Firewall (if created)"
  value       = module.networking.firewall_id
}

output "firewall_public_ip" {
  description = "Public IP of the Azure Firewall (if created)"
  value       = module.networking.firewall_public_ip
}

# Compute outputs
output "compute_vm_ids" {
  description = "IDs of created Virtual Machines"
  value       = module.compute.vm_ids
}

# Storage outputs
output "storage_account_names" {
  description = "Names of created Storage Accounts"
  value       = module.storage.storage_account_names
}