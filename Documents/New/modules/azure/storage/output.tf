output "storageId" {
  value = azurerm_storage_account.storage.id
}

output "storageName" {
  value = azurerm_storage_account.storage.name
}

output "storageKey" {
  value     = azurerm_storage_account.storage.primary_access_key
  sensitive = true
}

output "storageConnectionString" {
  value = azurerm_storage_account.storage.primary_connection_string
}
