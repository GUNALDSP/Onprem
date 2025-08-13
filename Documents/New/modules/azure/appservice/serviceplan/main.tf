resource "azurerm_service_plan" "appplan" {
  name                = var.aspName
  resource_group_name = var.rgname
  location            = var.location
  os_type             = var.aspOS
  sku_name            = var.aspSKU
  worker_count        = var.appWorkerCount
  tags                = var.tags
}