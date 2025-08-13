#Please do not modify the file contents
locals {
  subnetSpecs = {
    "${local.appSubnetName}" = {
      "maskbit" : 2,
      "index" : 0,
      "serviceDelegation" : true,
      "delegationName" : "Microsoft.Web/serverFarms",
      "delegationActions" : ["Microsoft.Network/virtualNetworks/subnets/action", "Microsoft.Network/virtualNetworks/subnets/join/action"]
    },
    "${local.containerSubnetName}" = {
      "maskbit" : 2,
      "index" : 1,
      "serviceDelegation" : true,
      "delegationName" : "Microsoft.ContainerInstance/containerGroups",
      "delegationActions" : ["Microsoft.Network/virtualNetworks/subnets/action", "Microsoft.Network/virtualNetworks/subnets/join/action"]
    },
    "${local.servicesSubnetName}" = {
      "maskbit" : 2,
      "index" : 2,
      "serviceDelegation" : false,
      "delegationName" : "",
      "delegationActions" : []
    }
  }
  dnsZoneSpecs = {
    sqlServer  = "privatelink.database.windows.net"
    blob       = "privatelink.blob.core.windows.net"
    file       = "privatelink.file.core.windows.net"
    redisCache = "privatelink.redis.cache.windows.net"
    vault      = "privatelink.vaultcore.azure.net"
  }
  pepSpecs = {
    "${local.pepNamePrefix}-blob"  = { "subresource" : ["blob"], "resourceId" : module.storage.storageId, "dnsZoneId" : [module.dns["blob"].dnsZoneId], "subnetId" : module.subnets["${local.servicesSubnetName}"].subnetId },
    "${local.pepNamePrefix}-file"  = { "subresource" : ["file"], "resourceId" : module.storage.storageId, "dnsZoneId" : [module.dns["file"].dnsZoneId], "subnetId" : module.subnets["${local.servicesSubnetName}"].subnetId },
    "${local.pepNamePrefix}-sql"   = { "subresource" : ["sqlServer"], "resourceId" : module.database.sqlServerId, "dnsZoneId" : [module.dns["sqlServer"].dnsZoneId], "subnetId" : module.subnets["${local.servicesSubnetName}"].subnetId },
    "${local.pepNamePrefix}-redis" = { "subresource" : ["redisCache"], "resourceId" : module.cache.redisId, "dnsZoneId" : [module.dns["redisCache"].dnsZoneId], "subnetId" : module.subnets["${local.servicesSubnetName}"].subnetId },
    "${local.pepNamePrefix}-vault" = { "subresource" : ["vault"], "resourceId" : module.vault.keyvaultId, "dnsZoneId" : [module.dns["vault"].dnsZoneId], "subnetId" : module.subnets["${local.servicesSubnetName}"].subnetId }
  }
  containerSpecs = {
    cron                             = { "image" : "turing-cron", "cpu" : "0.25", "memory" : "0.5", "environment_variables" : { ADMIN_PORTAL_URL = "${local.adminPortalURL}" }, "port" : false, "mount" : false },
    audit                            = { "image" : "turing-audit", "cpu" : "0.25", "memory" : "0.5", "environment_variables" : { ADMIN_PORTAL_URL = "${local.adminPortalURL}" }, "port" : false, "mount" : false },
    orchestrator                     = { "image" : "turing-orchestrator", "cpu" : "0.25", "memory" : "1", "environment_variables" : { ADMIN_PORTAL_URL = "${local.adminPortalURL}" }, "port" : false, "mount" : false },
    infobridge-writeback-worker      = { "image" : "turing-writeback-worker", "cpu" : "0.5", "memory" : "2", "environment_variables" : { ADMIN_PORTAL_URL = "${local.adminPortalURL}", PRODUCT_BUILD = "inforiver", LISTENER_MODE = "dataflow" }, "port" : false, "mount" : true },
    infobridge-transformation-worker = { "image" : "turing-datasource-integration-worker", "cpu" : "1", "memory" : "2", "environment_variables" : { ADMIN_PORTAL_URL = "${local.adminPortalURL}", PRODUCT_BUILD = "inforiver", SERVICE_NAME = "infobridgeTransformationWorker" }, "port" : false, "mount" : true },
    infobridge-visual-worker         = { "image" : "turing-visual-worker", "cpu" : "0.5", "memory" : "2", "environment_variables" : { ADMIN_PORTAL_URL = "${local.adminPortalURL}", PRODUCT_BUILD = "inforiver", SERVICE_NAME = "infobridgeVisualWorker", VISUAL_WORKER_LISTENER_MODE = "dataFlowSourceIntegration", DEFAULT_MODE = "Non-Aks" }, "port" : false, "mount" : true },
    writeback-worker                 = { "image" : "turing-writeback-worker", "cpu" : "0.5", "memory" : "3", "environment_variables" : { ADMIN_PORTAL_URL = "${local.adminPortalURL}" }, "port" : false, "mount" : false },
    writeback-worker2                = { "image" : "turing-writeback-worker", "cpu" : "0.5", "memory" : "3", "environment_variables" : { ADMIN_PORTAL_URL = "${local.adminPortalURL}" }, "port" : false, "mount" : false },
    auto-writeback-worker            = { "image" : "turing-writeback-worker", "cpu" : "0.5", "memory" : "3", "environment_variables" : { ADMIN_PORTAL_URL = "${local.adminPortalURL}", IS_AUTO_WRITEBACK_CONTAINER = "Y" }, "port" : true, "mount" : false },
    visual-worker                    = { "image" : "turing-cron", "cpu" : "0.25", "memory" : "0.5", "environment_variables" : { ADMIN_PORTAL_URL = "${local.adminPortalURL}" }, "port" : false, "mount" : false },
    infobridge-engine-worker         = { "image" : "turing-infobridge-engine", "cpu" : "0.25", "memory" : "4", "environment_variables" : { ADMIN_PORTAL_URL = "${local.adminPortalURL}", DUCKDB_MOUNT_PATH = "/mnt/azure", SERVER_MODE = "engine" }, "port" : true, "mount" : true },
    etl-worker                       = { "image" : "turing-etl-worker", "cpu" : "0.25", "memory" : "1", "environment_variables" : { ADMIN_PORTAL_URL = "${local.adminPortalURL}" }, "port" : false, "mount" : false },
    worker                           = { "image" : "turing-visual-worker", "cpu" : "0.25", "memory" : "2", "environment_variables" : { ADMIN_PORTAL_URL = "${local.adminPortalURL}" }, "port" : false, "mount" : false },
    datainput-engine-worker          = { "image" : "turing-infobridge-engine", "cpu" : "0.25", "memory" : "2", "environment_variables" : { ADMIN_PORTAL_URL = "${local.adminPortalURL}", DUCKDB_MOUNT_PATH = "/mnt/azure", PORT = "9007", SERVER_MODE = "ccv" }, "port" : true, "mount" : true },
    comment-worker                   = { "image" : "turing-worker", "cpu" : "0.25", "memory" : "1", "environment_variables" : { ADMIN_PORTAL_URL = "${local.adminPortalURL}", SERVICE_NAME = "commentWorker" }, "port" : false, "mount" : false },
    turing-mdm-worker                = { "image" : "turing-mdm-worker", "cpu" : "1", "memory" : "3", "environment_variables" : { ADMIN_PORTAL_URL = "${local.adminPortalURL}", PRODUCT_BUILD = "mde" }, "port" : false, "mount" : true },
    editable-visual-worker           = { "image" : "turing-visual-worker", "cpu" : "0.25", "memory" : "2", "environment_variables" : { ADMIN_PORTAL_URL = "${local.adminPortalURL}", PRODUCT_BUILD = "mde" }, "port" : false, "mount" : false }
  }
  containerGroups = {
    "1" = ["cron", "audit", "orchestrator", "infobridge-writeback-worker", "infobridge-transformation-worker", "infobridge-visual-worker", "writeback-worker", "infobridge-engine-worker", "etl-worker"]
    "2" = ["datainput-engine-worker", "writeback-worker2", "auto-writeback-worker", "worker", "comment-worker", "visual-worker"]
  }
  editableContainerGroups = {
    "3" = ["turing-mdm-worker", "editable-visual-worker"]
  }
  editableOnlyContainerGroups = {
    "1" = ["cron", "audit", "worker", "orchestrator", "comment-worker", "turing-mdm-worker", "editable-visual-worker"]
  }
  containerPortSpecs = {
    datainput-engine-worker  = { "port" : 9007, "protocol" : "TCP" },
    auto-writeback-worker    = { "port" : 90, "protocol" : "TCP" },
    infobridge-engine-worker = { "port" : 9006, "protocol" : "TCP" }
  }
  containerVolumeSpecs = {
    infobridge-writeback-worker      = { "name" : "infofilewbworkervolume", "mount_path" : "/mnt/azure", "share_name" : "${local.fileShare}", "storage_account_name" : module.storage.storageName, "storage_account_key" : sensitive(module.storage.storageKey) },
    infobridge-transformation-worker = { "name" : "infofiletransfvolume", "mount_path" : "/mnt/azure", "share_name" : "${local.fileShare}", "storage_account_name" : module.storage.storageName, "storage_account_key" : sensitive(module.storage.storageKey) },
    infobridge-visual-worker         = { "name" : "infofilevisualworkervolume", "mount_path" : "/mnt/azure", "share_name" : "${local.fileShare}", "storage_account_name" : module.storage.storageName, "storage_account_key" : sensitive(module.storage.storageKey) },
    datainput-engine-worker          = { "name" : "infofile", "mount_path" : "/mnt/azure", "share_name" : "${local.fileShare}", "storage_account_name" : module.storage.storageName, "storage_account_key" : sensitive(module.storage.storageKey) },
    turing-mdm-worker                = { "name" : "infofilemdmvolume", "mount_path" : "/mnt/azure", "share_name" : "${local.fileShare}", "storage_account_name" : module.storage.storageName, "storage_account_key" : sensitive(module.storage.storageKey) },
    infobridge-engine-worker         = { "name" : "infofileenginevolume", "mount_path" : "/mnt/azure", "share_name" : "${local.fileShare}", "storage_account_name" : module.storage.storageName, "storage_account_key" : sensitive(module.storage.storageKey) }
  }
  vaultSecrets = {
    aadAppSecret              = var.appSecret
    blobAccountKey            = module.storage.storageKey
    blobConnectionString      = module.storage.storageConnectionString
    containerRegistryPassword = var.dockerPassword
    redisPassword             = module.cache.redisPassword
    smtpPassword              = var.smtpKey
    sqlAdminPassword          = var.dbpassword
    workspaceLicense          = var.workspaceLicense
  }
  appSettings = {
    ADMIN_PORTAL_URL                       = local.adminPortalURL
    BLOB_ACCOUNT_KEY                       = "@Microsoft.KeyVault(VaultName=${local.keyvaultName};SecretName=blobAccountKey)"
    BLOB_ACCOUNT_NAME                      = "${local.storageName}"
    BLOB_CONNECTION_STRING                 = "@Microsoft.KeyVault(VaultName=${local.keyvaultName};SecretName=blobConnectionString)"
    BLOB_CONTAINER_NAME                    = local.blobContainer
    BOOTSTRAP_ON_PREMISE                   = "true"
    BOOTSTRAP_ON_PREMISE_WORKSPACE_ADMIN   = var.workspaceAdmin
    BOOTSTRAP_ON_PREMISE_WORKSPACE_DOMAIN  = var.workspaceDomain
    BOOTSTRAP_ON_PREMISE_WORKSPACE_LICENSE = "@Microsoft.KeyVault(VaultName=${local.keyvaultName};SecretName=workspaceLicense)"
    BOOTSTRAP_ON_PREMISE_WORKSPACE_NAME    = "${var.solutionName}"
    COMMENTWORKER_LISTENER_MODE            = "comment"
    COMMENTWORKER_QUEUE_NAME               = "turing-comment-immediate"
    DB_ENCRYPT                             = "true"
    DB_HOST                                = module.database.sqlServerHostName
    DB_NAME                                = local.sqlDBName
    DB_PASS                                = "@Microsoft.KeyVault(VaultName=${local.keyvaultName};SecretName=sqlAdminPassword)"
    DB_PORT                                = "1433"
    DB_SCHEMA                              = "dbo"
    DB_TYPE                                = "mssql"
    DB_USER                                = var.dbadmin
    DUCKDB_MEMORY_LIMIT                    = "2GB"
    DUCKDB_MOUNT_PATH                      = "/mnt/azure"
    ENABLE_AUDIT                           = "1"
    FROM_EMAIL_ADDRESS                     = local.smtpFromEmail
    GOOGLE_APP_CLIENT_ID                   = var.googleClientId
    GOOGLE_APP_SECRET_ID                   = var.googleClientSecret
    INFOBRIDGEVISUALWORKER_DEFAULT_MODE    = "Non-Aks"
    IB_ENGINE_ENDPOINT                     = var.product == "editable" ? "" : "${module.ircontainers[1].ipaddress}:9006"
    IR_ENGINE_ENDPOINT                     = var.product == "editable" ? "" : "${module.ircontainers[2].ipaddress}:9007"
    O365_APP_CLIENT_ID                     = var.appId
    O365_APP_SECRET_ID                     = "@Microsoft.KeyVault(VaultName=${local.keyvaultName};SecretName=aadAppSecret)"
    O365_APP_TENANT_ID                     = var.tenantID
    ORCHESTRATOR_DATAFLOW_AKS_MEMORY_LIMIT = "4Gi"
    PAGE_LOAD_WAIT_TIME                    = "150000"
    PRODUCT_BUILD                          = "common"
    PUPPETEER_PAGE_THRESHOLD               = "15"
    REDIS_HOST                             = module.cache.redisHost
    REDIS_KEY_PREFIX                       = "turing"
    REDIS_PASSWORD                         = "@Microsoft.KeyVault(VaultName=${local.keyvaultName};SecretName=redisPassword)"
    REDIS_PORT                             = module.cache.redisPort
    REDIS_TLS_ENABLED                      = "1"
    SMTP_API_KEY                           = "@Microsoft.KeyVault(VaultName=${local.keyvaultName};SecretName=smtpPassword)"
    SMTP_HOST                              = var.smtpHost
    SMTP_PORT                              = var.smtpPort
    SMTP_SERVICE                           = "custom"
    SMTP_USERNAME                          = var.smtpUser
    SUPPORTED_VISUAL_GUID                  = "2B7A5FD2992D434DAE0B149479307B7B"
    VALIDATE_REPORT_WAIT_TIME              = "35000"
    WEBSITES_CONTAINER_START_TIME_LIMIT    = "600"
    WORKER_QUEUE_NAME                      = "turing-email-notification"
  }
  roleMappings = {}
  appKvRole = { "scope" : module.vault.keyvaultId, "role" : "Key Vault Secrets User", "principal" : module.app.principal, "principalType" : "ServicePrincipal" }
  appLogSpecs = ["AppServiceHTTPLogs", "AppServiceConsoleLogs", "AppServiceAppLogs", "AppServiceIPSecAuditLogs", "AppServicePlatformLogs"]
}
