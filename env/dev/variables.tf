
variable "rgs" {
  type = map(object({
    name = string
    location = string
    tags = map(string)
  
  }))
}


variable "sts" {
  type = map(object({
    name = string
    resource_group_name = string
    location = string
    account_replication_type = string
    account_tier = string
  }))
}


variable "pip" {
  type = map(object({
    name = string
    resource_group_name = string
    location = string
    allocation_method = string
  }))
}

variable "vnet"{
  type = map(object({
    name = string
    resource_group_name = string
    location = string
    address_space = list(string)
  }))
}

variable "subnet" {
type = map(object({
  name = string
  resource_group_name = string
  virtual_network_name = string
  address_prefixes = list(string)
}))
}

variable "nsg"{
  type = map(object({
    resource_group_name = string
    location = string
    name = string
  }))
}

variable "nic"{
  type = map(object({
    name = string
    location = string
    resource_group_name = string
    ip_configuration = string
    subnet_key = string
    pip_key = string
  }))
}

variable "vm" {
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    size                = string
    admin_username      = string
    admin_password      = string
    nic_key             = string    
  }))
}
