variable "resource_group" {
  type        = string
  description = "Name of the resource group"
}

variable "location" {
  type        = string
  description = "Azure region where resources will be created"
}

variable "storage_account" {
  type        = string
  description = "Storage account name"
}

variable "virtual_network" {
  type        = string
  description = "Virtual network name"
}

variable "subnet" {
  type        = string
  description = "Subnet name"
}

variable "ip_address" {
  type        = string
  description = "Public IP name"
}

variable "virtual_machine" {
  type        = string
  description = "Virtual machine name"
}

variable "size" {
  type        = string
  description = "Size of the VM"
}

variable "username" {
  type        = string
  description = "Admin username for VM"
}

variable "password" {
  type        = string
  description = "Admin password for VM"
  sensitive   = true # 👈 sensitive rakha taki output me na dikhe
}

variable "publisher" {
  type        = string
  description = "Publisher for VM image"
}

variable "offer" {
  type        = string
  description = "Offer for VM image"
}

variable "sku" {
  type        = string
  description = "SKU for VM image"
}

variable "image_version" {
  type        = string
  description = "Version for VM image"
}

variable "nic" {}
variable "nsg" {}
