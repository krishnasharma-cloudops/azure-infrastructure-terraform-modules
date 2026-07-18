# Resource Group

module "resource_group" {
  source = "../../Child_module/azurerm_resource_group"
  rgs    = var.rgs
}

# Storage Account

module "storage_account" {
  depends_on = [module.resource_group]

  source = "../../Child_module/azurerm_storage_account"
  sts    = var.sts
}

# Virtual Network

module "virtual_network" {
  depends_on = [module.resource_group]

  source = "../../Child_module/azurerm_virtual_network"
  vnets  = var.vnets
}

# Subnet

module "subnet" {
  depends_on = [
    module.resource_group,
    module.virtual_network
  ]

  source  = "../../Child_module/azurerm_subnet"
  subnets = var.subnets
}

# Public IP

module "public_ip" {
  depends_on = [module.resource_group]

  source = "../../Child_module/azurerm_public_ip"
  pips   = var.pips
}

# Storage Container

module "storage_container" {
  depends_on = [
    module.storage_account,
    data.azurerm_storage_account.storage
  ]

  source = "../../Child_module/azurerm_storage_container"

  conts = {
    for key, value in var.conts : key => {
      name                  = value.name
      storage_account_id    = data.azurerm_storage_account.storage[value.storage_account_key].id
      container_access_type = value.container_access_type
    }
  }
}

# Network Interface

module "network_interface" {
  depends_on = [
    module.subnet,
    module.public_ip,
    data.azurerm_subnet.subnet,
    data.azurerm_public_ip.public_ip
  ]

  source = "../../Child_module/azurerm_nic"

  nics = {
    for key, value in var.nics : key => {
      name                = value.name
      resource_group_name = value.resource_group_name
      location            = value.location

      ip_configuration = {
        name                          = value.ip_configuration.name
        subnet_id                     = data.azurerm_subnet.subnet[value.ip_configuration.subnet_key].id
        public_ip_address_id          = data.azurerm_public_ip.public_ip[value.ip_configuration.public_ip_key].id
        private_ip_address_allocation = value.ip_configuration.private_ip_address_allocation
      }
    }
  }
}