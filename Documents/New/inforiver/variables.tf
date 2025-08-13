#This file has all the mandatory variables. Installation cannot proceed without providing inputs for all these variables.

#The subscription Id of the Azure subscription where Inforiver is going to be deployed
variable "subscription" {
  type        = string
  description = "Subscription ID where the resources are deployed"
}

#The solutionName input variable is the name for the whole deployment. Name of each resource will be prefixed with this value unless the resource name is provided in the optional variable file
variable "solutionName" {
  type        = string
  description = "Name of the whole deployment"
}

#Location - The region where the resources should be provisioned
variable "location" {
  type        = string
  description = "Location of the resources"
}

#CIDR IP range for the VNET
variable "cidr" {
  type        = list(string)
  description = "CIDR range for the VNET"
}

#Database Admin User - Username
variable "dbadmin" {
  type        = string
  description = "Default Admin User of the SQL Server"
  sensitive   = true
}

#Database Admin Password - Password
variable "dbpassword" {
  type        = string
  description = "Password of the Admin User"
  sensitive   = true
}

#Azure container registry Password
variable "dockerPassword" {
  type        = string
  sensitive   = true
  description = "Container Registry Password"
}

#Container Image Tag - Product Version
variable "imageTag" {
  type        = string
  description = "Container Image Tag / Product Version"
}

#Workspace License Key
variable "workspaceLicense" {
  type        = string
  description = "Product License obtained from the Licensing portal"
  sensitive   = true
}

#Workspace - Domain(s) - List of domains to be used in the organization - Comma separated values of the domains
#eg: "lumel.com,inforiver.com,xviz.com"
variable "workspaceDomain" {
  type        = string
  description = "List of domain(s) used in the organization"
}

#Bootstap Admin - The email address of the user who will be the primary admin who bootstraps the application
variable "workspaceAdmin" {
  type        = string
  description = "Bootstrap Admin User - Email address of the user"
}

#Entra ID - Tenant ID
variable "tenantID" {
  type        = string
  description = "Tenant ID of the Azure Entra tenant"
  sensitive   = true
}

#Entra ID - Client/App ID - ID of the registered App
variable "appId" {
  type        = string
  description = "Application ID (client ID) of the registered App"
  sensitive   = true
}

#Entra ID - App Secret 
variable "appSecret" {
  type        = string
  description = "Application Secret of the registered App"
  sensitive   = true
}


