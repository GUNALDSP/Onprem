resource "azurerm_key_vault_secret" "secret" {
  for_each     = var.vaultSecrets
  name         = each.key
  value        = each.value
  key_vault_id = var.keyvaultId
  lifecycle {
    ignore_changes = [
      name,
      value
    ]
  }
}