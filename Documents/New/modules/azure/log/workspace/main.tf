resource "azurerm_log_analytics_workspace" "log_analytics" {
  name                = var.lawName
  location            = var.location
  resource_group_name = var.rgname
  sku                 = var.lawSKU
  retention_in_days   = var.retentionDays
  tags                = var.tags
}