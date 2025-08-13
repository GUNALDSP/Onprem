resource "azurerm_redis_cache" "redis" {
  name                               = var.cacheName
  location                           = var.location
  resource_group_name                = var.rgname
  tags                               = var.tags
  capacity                           = var.capacity
  family                             = var.family
  sku_name                           = var.sku_name
  access_keys_authentication_enabled = var.adAuth == true ? false : true
  minimum_tls_version                = var.minTLS
  public_network_access_enabled      = false
  redis_configuration {
    active_directory_authentication_enabled = var.adAuth
    maxmemory_policy                        = var.memoryPolicy
  }
}