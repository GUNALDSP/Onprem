output "lawID" {
  value = azurerm_log_analytics_workspace.log_analytics.id
}

output "workspaceID" {
  value = azurerm_log_analytics_workspace.log_analytics.workspace_id
}

output "lawKey" {
  value     = azurerm_log_analytics_workspace.log_analytics.primary_shared_key
  sensitive = true
}