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
