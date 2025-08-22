resource "azurerm_network_interface" "nic-b" {
  name                = var.nic
  location            = var.location
  resource_group_name = var.resource_group

  ip_configuration {
    name                          = "internal"
    subnet_id                     = var.subnet_id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = var.public_ip_id
  }
}


resource "azurerm_network_security_group" "nsg-b" {
  name                = var.nsg
  location            = var.location
  resource_group_name = var.resource_group

  security_rule {
    name                       = "test123"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "*"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }

}

resource "azurerm_linux_virtual_machine" "vm-b" {
  name                = var.virtual_machine
  resource_group_name = var.resource_group
  location            = var.location
  size                = var.size
  admin_username      = var.username
  admin_password =var.password
  network_interface_ids = [
    azurerm_network_interface.nic-b.id,
  ]
disable_password_authentication =  false

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = var.publisher
    offer     = var.offer
    sku       = var.sku
    version   = var.image
  }
}
