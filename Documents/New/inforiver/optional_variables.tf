#This file contains all the optional variables for the deployment. The main file will use this value if an input is provided. Else, it makes use of the values generated from mandatory inputs.

#Update the rgname variable if you want to change the name of the resource group. Else, name generated from the solution name will be used
variable "rgname" {
  type        = string
  description = "Resource Group Name"
  default     = ""
}

#To apply tags for all the resource, update the tags here as a map. eg { Environment = "Production" }
variable "tags" {
  type        = map(string)
  description = "Tags to be applied for all resources"
  default     = {}
}

#To use custom name for the Virtual network name, use this variable
variable "vnetName" {
  type        = string
  description = "Virtual Network Name"
  default     = ""
}

#To create VNET and other networking components in a separate resource group, update this variable
#Update the rgname variable if you want to change the name of the resource group. Else, name generated from the solution name will be used
variable "vnetRGName" {
  type        = string
  description = "Resource Group Name of the VNET"
  default     = ""
}

#If custom DNS servers are used, use this variable to add them to the VNET
variable "dnsServers" {
  type        = list(string)
  description = "Custom DNS Servers List"
  default     = []
}

#Custom names for the subnets - 3 values in order - Appsubnet, ContainerSubnet & ServicesSubnet
variable "subnetNames" {
  type        = list(string)
  description = "Custom names for the Subnets - AppSubnet, ContainerSubnet & ServicesSubnet"
  default     = ["", "", ""]
}

#Custom name for the storage account - No special chars or spaces or hyphes or dashes - Only Aphabtes and Numbers
variable "storageName" {
  type        = string
  description = "Custom name for the storage account that hosts the fileshare and blob"
  default     = ""
}

#Storage account replication type - Change the replication type based on preference
#Allowed values - LRS, ZRS, GRS, GZRS,RAGRS & RAGZRS
variable "replication_type" {
  type        = string
  description = "Replication type for Azure Storage account"
  default     = "LRS"
}

#Storage account - Hierarchichal Namespace enablement - True (or) False
variable "hnsFlag" {
  type        = bool
  description = "HNS enablement flag"
  default     = true
}

#Name of the Blob storage container - Override this value to create a container with custom name
variable "blobContainer" {
  type        = string
  description = "Name of the Blob container to be created"
  default     = "inforiver"
}

#Name of the File share - Override this value to create a fileshare with custom name
variable "fileShare" {
  type        = string
  description = "Name of the FileShare"
  default     = "infofile"
}

#FIle Share Quota - Change this variable to adjust the fileshare quota (in GiB)
variable "fileQuota" {
  type        = number
  description = "Size of the fileshare"
  default     = 25
}

#SQL Server Name - Provide an input for this variable to set custom name for the database
variable "sqlServerName" {
  type        = string
  description = "Name of the SQL Server"
  default     = ""
}

#SQL Database Name - Provide an input for this variable to set a custom database name
variable "sqlDBName" {
  type        = string
  description = "Name of the SQL DB"
  default     = ""
}

#SQL Server Version 
variable "sqlVersion" {
  type        = string
  description = "Version of the SQL Server"
  default     = "12.0"
}

#SQL Database SKU
variable "dbSKU" {
  type        = string
  description = "SQL Database SKU to use"
  default     = "S3"
}

#SQL Database initial size
variable "dbSize" {
  type        = number
  description = "Initial size of the Database"
  default     = 250
}

#SQL Database Licensing model
#Allowed Values - 1.BasePrice   2.LicenseIncluded (To use Azure Hybrid Benefit)
variable "dbLicense" {
  type        = string
  description = "Database License Type"
  default     = "BasePrice"
}

#Azure SQL Database Backup storage replication
#Allowed Values - Local, Geo, Zone, GeoZone
variable "dbStorageType" {
  type        = string
  description = "Database Backup Storage Replication Type"
  default     = "Local"
}

#Private end point - name prefix
variable "pepNamePrefix" {
  type        = string
  description = "Custom Prefix for the private end points"
  default     = ""
}

#Redis Cache capacity
variable "cacheCapacity" {
  type        = number
  description = "Capacity of the Cache: C -> 1to 6 & P -> 1 to 5"
  default     = 1
}

#Redis Cache Name
variable "cacheName" {
  type        = string
  description = "Custom Name for the Redis Cache"
  default     = ""
}

#Redis cache Family
variable "cacheFamily" {
  type        = string
  description = "Family of the Cache: C-> Standard & Basic & P -> Premium"
  default     = "C"
}

#Redis cache SKU
variable "cacheSKU" {
  type        = string
  description = "SKU to use - Basic, Standard and Premium"
  default     = "Standard"
}

#Minimum TLS required for the Redis cache
variable "cacheMinTLS" {
  type        = string
  description = "Minimum TLS version to use with Cache"
  default     = "1.2"
}

#Is Entra Authentication enabled for Redis cache
variable "cacheADAuth" {
  type        = bool
  description = "Use Active Directory Authentication - true or false"
  default     = false
}

#Memory eviction policy used by the Redis cache
variable "cacheMaxMemPolicy" {
  type        = string
  description = "Memory management policy to use (eviction policy)"
  default     = "volatile-lru"
}

#KeyVaultName - Provide an input for this variable to set keyvault name
variable "keyvaultName" {
  type        = string
  description = "Custom name for the KeyVault"
  default     = ""
}

/*KeyVault - Network Policy. Set the value to true to set keyvault to access public connections.
Note - Inorder to set KeyVault to accept only private connections, terraform should be executed from internal network
If terraform is not executed from private network, set this value to true and configure this setting manually*/
variable "kvPubNetAccess" {
  type        = bool
  description = "Public Network Access Enabled"
  default     = false
}

#Change this input to set the keyvault SKU.
#Allowed values - standard, premium
variable "kvSKU" {
  type        = string
  description = "Default SKU for the KeyVault"
  default     = "standard"
}

#Change this input to update the vault access policy. Set this value to false to use AccessPolicy and true to use RBAC
variable "kvRbacAuth" {
  type        = string
  description = "KeyVault RBAC Auth enabled or disabled"
  default     = true
}

#Enable Logs for containers and App services
variable "enableLogs" {
  type        = bool
  description = "Enable Logging through Log Analytics"
  default     = true
}

#Provide an input for this variable to set a custom Log Analytics workspace
variable "lawName" {
  type        = string
  description = "Log Analytics Workspace Name"
  default     = ""
}

#Provide an input for this variable to set a custom resource group for logging
variable "lawRGName" {
  type        = string
  description = "Resource Group Name of the Log Analytics Workspace"
  default     = ""
}

#Log Analytics workspace SKU. Allowed values - PerNode, Standalone, Unlimited, PerGB2018 & LACluster
variable "lawSKU" {
  type        = string
  description = "Log Analytics workspace SKU"
  default     = "PerGB2018"
}

#Log Retention days. Number of days for which log should be retained. Minimum value: 30 days
variable "logRetentionDays" {
  type        = number
  description = "Number of log retention days"
  default     = 30
}

#Azure Container Registry Username
variable "dockerUser" {
  type        = string
  description = "Username of the Azure container registry user"
  sensitive   = true
  default     = "InfoRiverRead"
}

#Azure container registry URL
variable "registryURL" {
  type        = string
  description = "Docker registry URL"
  default     = "turing.azurecr.io"
}

#Admin Portal URL - If a custom URL is to be used for this application, please end the value here.
#A valid SSL certificate for this URL (hostname), DNS entry are required. Enter the value with a trailing /
variable "adminPortalURL" {
  type        = string
  description = "Custom URL for the application web endpoint"
  default     = ""
}

#Product selection - Slect the list of products to be installed
variable "product" {
  type        = string
  description = "Select the products to be installed"
  default     = "all"
  validation {
    condition     = contains(["all", "wbmatrix", "editable"], var.product)
    error_message = "Wrong Product Selection. Allowed values - all (or) wbmatrix (or) editable"
  }
}

#Update the Prefix for Container Group Name 
variable "containerGroupNamePrefix" {
  type        = string
  description = "Container Groups - Name Prefix. Will be suffixed with 1,2,3.."
  default     = ""
}

#Email server config details
#SMTP Host - Set the smtp host value by updating this parameter
variable "smtpHost" {
  type        = string
  description = "Hostname of the SMTP server or the SMTP Relay service"
  default     = ""
}

#SMTP Port - Set the smtp port value by updating this parameter
variable "smtpPort" {
  type        = number
  description = "Port of the SMTP server or the SMTP Relay service"
  default     = 25
}

#SMTP Serviec - Set the SMTP service type using this parameter. Set Office365 for M365 and Custom for other services
variable "smtpService" {
  type        = string
  description = "SMTP Service"
  default     = "custom"
}

#SMTP Username - Username for the SMTP service
variable "smtpUser" {
  type        = string
  description = "Username of the SMTP service login"
  default     = ""
}

#SMTP Password - Password/API Key for the SMTP service
variable "smtpKey" {
  type        = string
  description = "Password / API Key pf the SMTP service"
  default     = ""
}

#SMTP TLS Authentication requirement - STARTTLS
variable "smtpTLSEnabled" {
  type        = number
  description = "TLS enabled for Authentication"
  default     = 0
}

#SMTP TLS requirement - Service 
variable "smtpTLSRequire" {
  type        = number
  description = "TLS enforced on the server"
  default     = 1
}

#SMTP - From email address
variable "smtpFromEmail" {
  type        = string
  description = "Email address to be used for the sender address"
  default     = ""
}

#Google App - Id & Secret - Optional - Used for connection to Google drive
variable "googleClientId" {
  type        = string
  description = "Google App Client ID"
  default     = ""
}

variable "googleClientSecret" {
  type        = string
  description = "Google App Client Secret"
  default     = ""
  sensitive   = true
}

#App Service Plan Name - Provide an input for this variable to change the default ASP name
variable "aspName" {
  type        = string
  description = "App Service Plan Name"
  default     = ""
}

#App Service Plan SKU - Provide an input to change the SKU
variable "aspSKU" {
  type        = string
  description = "SKU to be used by the ASP"
  default     = "P1v3"
}

#App Service Plan OS - Provide an input to change the default OS
variable "aspOS" {
  type        = string
  description = "Operating System to be used by the ASP"
  default     = "Linux"
  validation {
    condition     = contains(["Linux", "Windows", "WindowsContainer"], var.aspOS)
    error_message = "Wrong OS Type. Please select allowed values for App OS"
  }
}

#App Service Plan SKU - Provide an input to change the App instance count
variable "appWorkerCount" {
  type        = number
  description = "Total number of worker instances to be assigned"
  default     = 1
}

#App service name - Provide an input to change the app service name
variable "appName" {
  type        = string
  description = "App Service Plan Name"
  default     = ""
}

#Identity type to be used for Managed identity authentication 
variable "identityType" {
  type        = string
  description = "Identity Type to be Assigned"
  default     = "SystemAssigned"
}

#Minimum TLS version to be used by the AppService
variable "appMinTLS" {
  type        = string
  description = "Application Minimum TLS Version"
  default     = "1.2"
}