output "vnet_id" {
  description = "ID of the Virtual Network"
  value       = azurerm_virtual_network.this.id
}

output "vnet_name" {
  description = "Name of the Virtual Network"
  value       = azurerm_virtual_network.this.name
}

output "subnet_ids" {
  description = "Map of subnet name -> subnet id"
  value       = { for k, s in azurerm_subnet.this : k => s.id }
}

output "subnet_names" {
  description = "List of subnet names created"
  value       = keys(azurerm_subnet.this)
}

output "nsg_id" {
  description = "ID of the Network Security Group"
  value       = azurerm_network_security_group.this.id
}

output "nsg_rule_ids" {
  description = "Map of NSG rule name -> id"
  value       = { for k, r in azurerm_network_security_rule.this : k => r.id }
}


output "firewall_id" {
  description = "Azure Firewall resource ID"
  value       = azurerm_firewall.this.id
}

output "firewall_public_ip" {
  description = "Azure Firewall public IP address"
  value       = azurerm_public_ip.firewall.ip_address
}
