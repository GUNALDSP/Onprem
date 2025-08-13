module "resourceGroup" {
  source   = "../modules/azure/rg"
  rgname   = local.rgname
  location = var.location
  tags     = var.tags
}

module "vnetResourceGroup" {
  source   = "../modules/azure/rg"
  count    = var.vnetRGName != "" ? 1 : 0
  rgname   = local.vnetRGName
  location = var.location
  tags     = var.tags
}

module "vnet" {
  source     = "../modules/azure/network/vnet"
  vnetName   = local.vnetName
  location   = var.location
  rgname     = local.vnetRGName
  cidr       = var.cidr
  dnsServers = var.dnsServers
  tags       = var.tags
  depends_on = [module.resourceGroup, module.vnetResourceGroup]
}

module "subnets" {
  source            = "../modules/azure/network/subnet"
  for_each          = local.subnetSpecs
  subnetName        = each.key
  rgname            = local.vnetRGName
  vnetName          = local.vnetName
  cidr              = [cidrsubnet(var.cidr[0], each.value.maskbit, each.value.index)]
  serviceDelegation = each.value.serviceDelegation
  delegationName    = each.value.delegationName
  delegationActions = each.value.delegationActions
  depends_on        = [module.vnet]
}

module "dns" {
  source     = "../modules/azure/network/dnszone"
  for_each   = local.dnsZoneSpecs
  dnsService = each.key
  dnsZone    = each.value
  rgname     = local.vnetRGName
  tags       = var.tags
  vnetId     = module.vnet.vnetId
  depends_on = [module.vnet]
}

module "storage" {
  source           = "../modules/azure/storage"
  storageName      = local.storageName
  rgname           = local.rgname
  location         = var.location
  replication_type = var.replication_type
  hnsFlag          = var.hnsFlag
  tags             = var.tags
  blobContainer    = local.blobContainer
  fileShare        = local.fileShare
  fileQuota        = var.fileQuota
  depends_on       = [module.resourceGroup]
}

module "database" {
  source        = "../modules/azure/database"
  rgname        = local.rgname
  location      = var.location
  tags          = var.tags
  sqlServerName = local.sqlServerName
  sqlDBName     = local.sqlDBName
  sqlVersion    = var.sqlVersion
  dbSKU         = var.dbSKU
  dbLicense     = var.dbLicense
  dbSize        = var.dbSize
  dbStorageType = var.dbStorageType
  dbadmin       = var.dbadmin
  dbpassword    = var.dbpassword
  depends_on    = [module.resourceGroup]
}

module "cache" {
  source       = "../modules/azure/redis"
  cacheName    = local.cacheName
  rgname       = local.rgname
  location     = var.location
  tags         = var.tags
  capacity     = var.cacheCapacity
  family       = var.cacheFamily
  sku_name     = var.cacheSKU
  adAuth       = var.cacheADAuth
  minTLS       = var.cacheMinTLS
  memoryPolicy = var.cacheMaxMemPolicy
  depends_on   = [module.resourceGroup]
}

module "vault" {
  source        = "../modules/azure/security/keyvault"
  keyvaultName  = local.keyvaultName
  location      = var.location
  tags          = var.tags
  rgname        = local.rgname
  publicNetwork = var.kvPubNetAccess
  sku_name      = var.kvSKU
  rbacAuth      = var.kvRbacAuth
  depends_on    = [module.resourceGroup]
}

module "pep" {
  source      = "../modules/azure/network/pep"
  for_each    = local.pepSpecs
  name        = each.key
  location    = var.location
  tags        = var.tags
  rgname      = local.vnetRGName
  subnetId    = each.value.subnetId
  resourceId  = each.value.resourceId
  subresource = each.value.subresource
  dnsZoneId   = each.value.dnsZoneId
  depends_on  = [module.storage, module.database, module.cache, module.vault, module.subnets, module.dns]
}

module "logResourceGroup" {
  source   = "../modules/azure/rg"
  count    = (var.lawRGName != "" && var.enableLogs) ? 1 : 0
  rgname   = local.lawRGName
  location = var.location
  tags     = var.tags
}

module "logging" {
  source        = "../modules/azure/log/workspace"
  count         = var.enableLogs ? 1 : 0
  lawName       = local.lawName
  location      = var.location
  rgname        = local.lawRGName
  lawSKU        = var.lawSKU
  retentionDays = var.logRetentionDays
  tags          = var.tags
  depends_on    = [module.resourceGroup, module.logResourceGroup]
}

module "ircontainers" {
  source               = "../modules/azure/compute/container"
  for_each             = (var.product == "all" || var.product == "wbmatrix") ? local.containerGroups : {}
  containerGroupName   = "${local.containerGroupNamePrefix}${each.key}"
  location             = var.location
  rgname               = local.rgname
  tags                 = var.tags
  solutionName         = lower(var.solutionName)
  subnetID             = [module.subnets["${local.containerSubnetName}"].subnetId]
  ipType               = "Private"
  enableLogs           = var.enableLogs
  lawID                = var.enableLogs ? module.logging[0].workspaceID : null
  lawKey               = var.enableLogs ? module.logging[0].lawKey : null
  registryURL          = var.registryURL
  dockerUser           = var.dockerUser
  dockerPassword       = var.dockerPassword
  imageTag             = var.imageTag
  containerList        = each.value
  containerSpecs       = local.containerSpecs
  containerPortSpecs   = local.containerPortSpecs
  containerVolumeSpecs = local.containerVolumeSpecs
  depends_on           = [module.pep, module.logging]
}

module "editablecontainers" {
  source               = "../modules/azure/compute/container"
  for_each             = var.product == "all" ? local.editableContainerGroups : {}
  containerGroupName   = "${local.containerGroupNamePrefix}${each.key}"
  location             = var.location
  rgname               = local.rgname
  tags                 = var.tags
  solutionName         = lower(var.solutionName)
  subnetID             = [module.subnets["${local.containerSubnetName}"].subnetId]
  ipType               = "None"
  enableLogs           = var.enableLogs
  lawID                = var.enableLogs ? module.logging[0].workspaceID : null
  lawKey               = var.enableLogs ? module.logging[0].lawKey : null
  registryURL          = var.registryURL
  dockerUser           = var.dockerUser
  dockerPassword       = var.dockerPassword
  imageTag             = var.imageTag
  containerList        = each.value
  containerSpecs       = local.containerSpecs
  containerPortSpecs   = local.containerPortSpecs
  containerVolumeSpecs = local.containerVolumeSpecs
  depends_on           = [module.pep, module.logging]
}

module "alleditablecontainers" {
  source               = "../modules/azure/compute/container"
  for_each             = var.product == "editable" ? local.editableOnlyContainerGroups : {}
  containerGroupName   = "${local.containerGroupNamePrefix}${each.key}"
  location             = var.location
  rgname               = local.rgname
  tags                 = var.tags
  solutionName         = lower(var.solutionName)
  subnetID             = [module.subnets["${local.containerSubnetName}"].subnetId]
  ipType               = "None"
  enableLogs           = var.enableLogs
  lawID                = var.enableLogs ? module.logging[0].workspaceID : null
  lawKey               = var.enableLogs ? module.logging[0].lawKey : null
  registryURL          = var.registryURL
  dockerUser           = var.dockerUser
  dockerPassword       = var.dockerPassword
  imageTag             = var.imageTag
  containerList        = each.value
  containerSpecs       = local.containerSpecs
  containerPortSpecs   = local.containerPortSpecs
  containerVolumeSpecs = local.containerVolumeSpecs
  depends_on           = [module.pep, module.logging]
}

module "secrets" {
  source       = "../modules/azure/security/keyvault/secrets"
  vaultSecrets = local.vaultSecrets
  keyvaultId   = module.vault.keyvaultId
  depends_on   = [module.vault, module.database, module.storage, module.cache]
}

module "plan" {
  source         = "../modules/azure/appservice/serviceplan"
  aspName        = local.aspName
  rgname         = local.rgname
  location       = var.location
  aspSKU         = var.aspSKU
  aspOS          = var.aspOS
  appWorkerCount = var.appWorkerCount
  tags           = var.tags
  depends_on     = [module.resourceGroup]
}

module "app" {
  source         = "../modules/azure/appservice/linuxapp"
  appName        = local.appName
  rgname         = local.rgname
  location       = var.location
  tags           = var.tags
  appMinTLS      = var.appMinTLS
  registryURL    = var.registryURL
  dockerUser     = var.dockerUser
  dockerPassword = var.dockerPassword
  imageTag       = var.imageTag
  dockerImage    = "turing-api"
  appSettings    = local.appSettings
  identityType   = var.identityType
  appSubnetId    = module.subnets["${local.appSubnetName}"].subnetId
  aspId          = module.plan.aspId
  depends_on     = [module.secrets, module.plan]
}

module "roles" {
  source        = "../modules/azure/security/iam"
  for_each      = local.roleMappings
  scope         = each.value.scope
  role          = each.value.role
  principal     = each.value.principal
  principalType = each.value.principalType
  depends_on    = [module.secrets, module.app]
}

module "kvapprole"{
  source        = "../modules/azure/security/iam"
  count = var.kvRbacAuth ? 1 : 0
  scope         = local.appKvRole.scope
  role          = local.appKvRole.role
  principal     = local.appKvRole.principal
  principalType = local.appKvRole.principalType
  depends_on    = [module.secrets, module.app]
}

module "kvappaccesspolicy" {
  source      = "../modules/azure/security/keyvault/accesspolicy"
  count       = var.kvRbacAuth ? 0 : 1
  tenantID    = var.tenantID
  objectID    = module.app.principal
  keyvaultID  = module.vault.keyvaultId
  permissions = ["Get", "List"]
  depends_on    = [module.secrets, module.app]
}

module "applogs" {
  source      = "../modules/azure/log/appinsights"
  count       = var.enableLogs ? 1 : 0
  name        = "${local.appName}-logs"
  appId       = module.app.appId
  lawId       = module.logging[0].lawID
  appLogSpecs = local.appLogSpecs
  depends_on  = [module.app, module.logging]
}
  