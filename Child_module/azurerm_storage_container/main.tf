resource "azurerm_storage_container" "devcnt" {
    for_each = var.conts

    name = each.value.name
    storage_account_id = each.value.storage_account_id
    container_access_type = each.value.container_access_type
  
}