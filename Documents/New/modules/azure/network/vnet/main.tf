resource "azurerm_virtual_network" "vnet" {
  name                = var.vnetName
  location            = var.location
  resource_group_name = var.rgname
  address_space       = var.cidr
  dns_servers         = length(var.dnsServers) > 0 ? var.dnsServers : null
  tags                = var.tags
}