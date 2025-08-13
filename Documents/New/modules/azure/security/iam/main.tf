resource "azurerm_role_assignment" "iam" {
  scope                = var.scope
  role_definition_name = var.role
  principal_id         = var.principal
  principal_type       = var.principalType
}