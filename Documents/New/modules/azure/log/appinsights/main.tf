resource "azurerm_monitor_diagnostic_setting" "applogs" {
  name                       = var.name
  target_resource_id         = var.appId
  log_analytics_workspace_id = var.lawId
  dynamic "enabled_log" {
    for_each = var.appLogSpecs
    content {
      category = enabled_log.value
    }
  }
  enabled_metric {
    category = "AllMetrics"
  }
}