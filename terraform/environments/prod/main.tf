resource "azurerm_resource_group" "this" {
  name     = "rg-${var.name}"
  location = var.location
}

module "network" {
  source = "../../modules/network"

  name                = var.name
  location            = azurerm_resource_group.this.location
  resource_group_name = azurerm_resource_group.this.name
  admin_ip            = var.admin_ip
}

module "vm" {
  source = "../../modules/vm"

  name                = var.name
  resource_group_name = azurerm_resource_group.this.name
  location            = azurerm_resource_group.this.location
  subnet_id           = module.network.vm_subnet_id # check modules/network/outputs.tf for exact name
  vm_size             = var.vm_size # also add if modules/vm/variables.tf has no default
  admin_username      = var.admin_username # also add if modules/vm/variables.tf has no default
  ssh_public_key      = var.ssh_public_key
}
