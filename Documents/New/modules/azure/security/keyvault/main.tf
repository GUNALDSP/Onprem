data "azurerm_client_config" "current" {}

resource "azurerm_key_vault" "keyvault" {
  name                          = var.keyvaultName
  location                      = var.location
  resource_group_name           = var.rgname
  tenant_id                     = data.azurerm_client_config.current.tenant_id
  sku_name                      = var.sku_name
  enable_rbac_authorization     = var.rbacAuth
  public_network_access_enabled = var.publicNetwork
  tags                          = var.tags
}

resource "azurerm_key_vault_access_policy" "accesspolicy" {
  count              = var.rbacAuth ? 0 : 1
  key_vault_id       = azurerm_key_vault.keyvault.id
  tenant_id          = data.azurerm_client_config.current.tenant_id
  object_id          = data.azurerm_client_config.current.object_id
  secret_permissions = ["Get", "Set", "List", "Delete"]
}

resource "azurerm_role_assignment" "kvrole" {
  count                = var.rbacAuth ? 1 : 0
  scope                = azurerm_key_vault.keyvault.id
  role_definition_name = "Key Vault Secrets Officer"
  principal_id         = data.azurerm_client_config.current.object_id
}