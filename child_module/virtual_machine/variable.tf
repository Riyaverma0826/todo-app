  variable "virtual_machine" {}
  variable "resource_group" {}
  variable "location" {}
  variable "nsg" {}
  variable "nic" {}
  variable "publisher" {}
variable "offer" {}
variable "sku" {}
variable "image" {}
variable "size" {}
variable "username" {}
variable "password" {}
variable "subnet_id" {
  type = string
}

variable "public_ip_id" {
  type = string
}
