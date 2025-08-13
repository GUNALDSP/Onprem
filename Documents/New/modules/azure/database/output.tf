output "sqlServerId" {
  value = azurerm_mssql_server.sqlserver.id
}

output "sqlServerHostName" {
  value = azurerm_mssql_server.sqlserver.fully_qualified_domain_name
}

output "sqlDBId" {
  value = azurerm_mssql_database.sqldb.id
}