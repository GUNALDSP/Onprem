resource "azurerm_linux_web_app" "app" {
  name                      = var.appName
  resource_group_name       = var.rgname
  service_plan_id           = var.aspId
  https_only                = true
  location                  = var.location
  virtual_network_subnet_id = var.appSubnetId
  identity {
    type = var.identityType
  }
  site_config {
    minimum_tls_version    = var.appMinTLS
    always_on              = true
    vnet_route_all_enabled = true
    application_stack {
      docker_image_name        = "${var.dockerImage}:${var.imageTag}"
      docker_registry_url      = "https://${var.registryURL}"
      docker_registry_username = var.dockerUser
      docker_registry_password = var.dockerPassword
    }
  }
  app_settings = var.appSettings
}