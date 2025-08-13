variable "location" {
  type        = string
  description = "Region in which ASP should be hosted"
}

variable "appName" {
  type        = string
  description = "App Service Plan Name"
}

variable "rgname" {
  type        = string
  description = "Resource group of the ASP"
}

variable "tags" {
  type        = map(string)
  description = "Tags to be applied for the ASP"
  default     = {}
}

variable "aspId" {
  type        = string
  description = "SKU to be used by the ASP"
}

variable "appMinTLS" {
  type        = string
  description = "Application Minimum TLS Version"
}

variable "dockerPassword" {
  type        = string
  sensitive   = true
  description = "Container Registry Password"
}

variable "dockerUser" {
  type        = string
  description = "Username of the Azure container registry user"
  sensitive   = true
}

variable "registryURL" {
  type        = string
  description = "Docker registry URL"
  default     = "turing.azurecr.io"
}

variable "dockerImage" {
  type        = string
  description = "Docker image to be used by the app"
}

variable "imageTag" {
  type        = string
  description = "Container Image Tag / Product Version"
}

variable "appSettings" {
  type        = map(string)
  description = "Key Value Pairs of all App Environmental Variables"
  default     = {}
}

variable "identityType" {
  type        = string
  description = "Identity Type to be Assigned"
  default     = "SystemAssigned"
}

variable "appSubnetId" {
  type        = string
  description = "Subnet ID of the subnet that is delegated for the App"
}

