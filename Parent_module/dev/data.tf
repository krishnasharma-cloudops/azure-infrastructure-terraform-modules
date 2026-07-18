# Read storage accounts after storage-account module creates them

data "azurerm_storage_account" "storage" {
  depends_on = [module.storage_account]

  for_each = var.sts

  name                = each.value.name
  resource_group_name = each.value.resource_group_name
}

# Read subnets after subnet module creates them

data "azurerm_subnet" "subnet" {
  depends_on = [module.subnet]

  for_each = var.subnets

  name                 = each.value.name
  resource_group_name  = each.value.resource_group_name
  virtual_network_name = each.value.virtual_network_name
}

# Read public IP addresses after public-IP module creates them

data "azurerm_public_ip" "public_ip" {
  depends_on = [module.public_ip]

  for_each = var.pips

  name                = each.value.name
  resource_group_name = each.value.resource_group_name
}