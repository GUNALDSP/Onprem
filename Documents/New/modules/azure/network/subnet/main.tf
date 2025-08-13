resource "azurerm_subnet" "subnet" {
  name                 = var.subnetName
  resource_group_name  = var.rgname
  virtual_network_name = var.vnetName
  address_prefixes     = var.cidr

  dynamic "delegation" {
    for_each = var.serviceDelegation == true ? [1] : []
    content {
      name = "delegation"
      service_delegation {
        name    = var.delegationName
        actions = var.delegationActions
      }
    }
  }
  lifecycle {
    ignore_changes = [delegation]
  }
}