resource "azurerm_private_endpoint" "pep" {
  name                          = var.name
  location                      = var.location
  resource_group_name           = var.rgname
  subnet_id                     = var.subnetId
  custom_network_interface_name = "${var.name}-nic"

  private_service_connection {
    name                           = var.name
    private_connection_resource_id = var.resourceId
    subresource_names              = var.subresource
    is_manual_connection           = false
  }

  private_dns_zone_group {
    name                 = var.name
    private_dns_zone_ids = var.dnsZoneId
  }
}