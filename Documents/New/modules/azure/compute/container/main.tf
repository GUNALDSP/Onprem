resource "azurerm_container_group" "container" {
  name                = var.containerGroupName
  location            = var.location
  resource_group_name = var.rgname
  tags                = var.tags
  subnet_ids          = var.subnetID
  os_type             = "Linux"
  ip_address_type     = var.ipType
  dynamic "dns_config" {
    for_each = length(var.dnsServers) > 0 ? [1] : []
    content {
      nameservers = var.dnsServers
    }
  }
  dynamic "diagnostics" {
    for_each = var.enableLogs ? [1] : []
    content {
      log_analytics {
        workspace_id  = var.lawID
        workspace_key = var.lawKey
      }
    }
  }
  image_registry_credential {
    server   = var.registryURL
    username = var.dockerUser
    password = var.dockerPassword
  }
  dynamic "container" {
    for_each = var.containerList
    content {
      name                  = "${var.solutionName}-${container.value}-container"
      image                 = "${var.registryURL}/${var.containerSpecs[container.value].image}:${var.imageTag}"
      cpu                   = var.containerSpecs[container.value].cpu
      memory                = var.containerSpecs[container.value].memory
      environment_variables = var.containerSpecs[container.value].environment_variables

      dynamic "ports" {
        for_each = var.containerSpecs[container.value].port ? [1] : []
        content {
          port     = var.containerPortSpecs[container.value].port
          protocol = var.containerPortSpecs[container.value].protocol
        }
      }

      dynamic "volume" {
        for_each = var.containerSpecs[container.value].mount ? [1] : []
        content {
          name                 = var.containerVolumeSpecs[container.value].name
          mount_path           = var.containerVolumeSpecs[container.value].mount_path
          share_name           = var.containerVolumeSpecs[container.value].share_name
          storage_account_name = var.containerVolumeSpecs[container.value].storage_account_name
          storage_account_key  = var.containerVolumeSpecs[container.value].storage_account_key
        }
      }
    }
  }
}