output "public_ip" {
  value = azurerm_public_ip.public_ip.ip_address
}

output "private_ip" {
  value = azurerm_network_interface.Azure-VM_NIC.ip_configuration.0.private_ip_address
}

output "vm_id" {
  value = azurerm_linux_virtual_machine.main.id
}