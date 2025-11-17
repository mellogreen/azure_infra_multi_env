output "vm_ids" {
  value = azurerm_linux_virtual_machine.example.*.id
}

output "vm_public_ips" {
  value = azurerm_public_ip.example.*.ip_address
}

output "vm_admin_username" {
  value = var.admin_username
}