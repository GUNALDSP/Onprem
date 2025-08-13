resource "azurerm_private_dns_zone" "dnszone" {
  name                = var.dnsZone
  resource_group_name = var.rgname
  tags                = var.tags
}

resource "azurerm_private_dns_zone_virtual_network_link" "dnslink" {
  name                  = "${var.dnsService}-dns-link"
  resource_group_name   = var.rgname
  private_dns_zone_name = azurerm_private_dns_zone.dnszone.name
  virtual_network_id    = var.vnetId
}