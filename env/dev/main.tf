module "rg" {
  source   = "../../modules/resource_group"
  for_each = var.rgs
  name     = each.value.name
  location = each.value.location
  tags     = each.value.tags
}

module "storageaccount" {
  source                   = "../../modules/storage_account"
  for_each                 = var.sts
  name                     = each.value.name
  resource_group_name      = each.value.resource_group_name
  account_replication_type = each.value.account_replication_type
  account_tier             = each.value.account_tier
  location                 = each.value.location
}

module "pip" {
  source              = "../../modules/public_ip"
  for_each            = var.pip
  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  allocation_method   = each.value.allocation_method
}

module "vnet" {
  source              = "../../modules/virtual_network"
  for_each            = var.vnet
  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  address_space       = each.value.address_space

}

module "subnet" {
  source               = "../../modules/subnet"
  for_each             = var.subnet
  name                 = each.value.name
  resource_group_name  = each.value.resource_group_name
  virtual_network_name = each.value.virtual_network_name
  address_prefixes     = each.value.address_prefixes
}

module "nsg" {
  source              = "../../modules/network_security_group"
  for_each            = var.nsg
  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location

}

module "nic" {
  source                = "../../modules/network_interface"
  for_each              = var.nic
  depends_on            = [module.subnet, module.pip]
  name                  = each.value.name
  location              = each.value.location
  resource_group_name   = each.value.resource_group_name
  ip_configuration      = each.value.ip_configuration
  subnet_id             = module.subnet[each.value.subnet_key].subnet_id
  

}

module "vm" {
  source              = "../../modules/virtual_machine"
  for_each            = var.vm
  depends_on          = [module.nic, module.rg]
  name                = each.value.name
  resource_group_name = each.value.resource_group_name
  location            = each.value.location
  size                = each.value.size
  admin_username      = each.value.admin_username
  admin_password      = each.value.admin_password
  nic_id              = module.nic[each.value.nic_key].nic_id

}
