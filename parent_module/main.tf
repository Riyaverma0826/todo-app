module "resource_group" {
  source         = "../child_module/resource_group"
  resource_group = var.resource_group
  location       = var.location
}

module "storage_account" {
  depends_on      = [module.resource_group]
  source          = "../child_module/storage_account"
  storage_account = var.storage_account
  resource_group  = var.resource_group
  location        = var.location
}

module "virtual_network" {
  depends_on      = [module.resource_group]
  source          = "../child_module/virtual_network"
  virtual_network = var.virtual_network
  location        = var.location
  resource_group  = var.resource_group
}

module "subnet" {
  depends_on      = [module.virtual_network]
  source          = "../child_module/subnet"
  subnet          = var.subnet
  resource_group  = var.resource_group
  virtual_network = var.virtual_network
}

module "ip_address" {
  source         = "../child_module/ip_address"
  ip_address     = var.ip_address
  resource_group = var.resource_group
  location       = var.location
}

module "virtual_machine" {
  depends_on      = [module.subnet]
  source          = "../child_module/virtual_machine"
  virtual_machine = var.virtual_machine
  resource_group  = var.resource_group
  location        = var.location
  size            = var.size
  username        = var.username
  password        = var.password
  publisher       = var.publisher
  offer           = var.offer
  sku             = var.sku
  image           = var.image_version
  nic             = var.nic
  nsg             = var.nsg
subnet_id    = module.subnet.subnet_id
public_ip_id = module.ip_address.public_ip_id

}
