resource "azurerm_public_ip" "ip" {
  name                = var.ip_address
  location            = var.location
  resource_group_name = var.resource_group
  allocation_method   = "Dynamic"
  sku                 = "Basic"
}

