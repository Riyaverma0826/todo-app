resource "azurerm_storage_account" "stg-block" {
  name                     = var.storage_account
  resource_group_name      = var.resource_group
  location                 = var.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
}
