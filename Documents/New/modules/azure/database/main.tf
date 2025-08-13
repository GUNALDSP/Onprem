resource "azurerm_mssql_server" "sqlserver" {
  name                          = var.sqlServerName
  resource_group_name           = var.rgname
  location                      = var.location
  version                       = var.sqlVersion
  administrator_login           = var.dbadmin
  administrator_login_password  = var.dbpassword
  tags                          = var.tags
  public_network_access_enabled = "false"
}

resource "azurerm_mssql_database" "sqldb" {
  name                 = var.sqlDBName
  server_id            = azurerm_mssql_server.sqlserver.id
  sku_name             = var.dbSKU
  max_size_gb          = var.dbSize
  zone_redundant       = false
  read_replica_count   = 0
  storage_account_type = var.dbStorageType
  license_type         = var.dbLicense
}