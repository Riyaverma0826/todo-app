resource "azurerm_virtual_network" "vnet-b" {
  name                = var.virtual_network
  location            = var.location
  resource_group_name = var.resource_group
  address_space       =   ["10.0.0.0/16"]
}
