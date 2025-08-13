resource "azurerm_storage_account" "storage" {
  name                          = var.storageName
  resource_group_name           = var.rgname
  location                      = var.location
  account_tier                  = "Standard"
  account_replication_type      = var.replication_type
  public_network_access_enabled = false
  is_hns_enabled                = var.hnsFlag
  tags                          = var.tags
}

resource "azurerm_storage_container" "blob" {
  name                  = var.blobContainer
  storage_account_id    = azurerm_storage_account.storage.id
  container_access_type = "private"
}

resource "azurerm_storage_share" "file" {
  name               = var.fileShare
  storage_account_id = azurerm_storage_account.storage.id
  access_tier        = "TransactionOptimized"
  quota              = var.fileQuota
}