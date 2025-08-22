resource "azurerm_subnet" "subnet" {
  name                 = var.subnet
  resource_group_name  = var.resource_group
  virtual_network_name = var.virtual_network
  address_prefixes     = ["10.0.1.0/24"]
}

