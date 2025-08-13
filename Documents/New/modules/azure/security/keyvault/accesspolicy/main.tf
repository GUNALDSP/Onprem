resource "azurerm_key_vault_access_policy" "accesspolicy" {
  key_vault_id       = var.keyvaultID
  tenant_id          = var.tenantID
  object_id          = var.objectID
  secret_permissions = var.permissions
}