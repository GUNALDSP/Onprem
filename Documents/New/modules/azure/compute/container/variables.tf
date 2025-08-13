variable "containerGroupName" {
  type        = string
  description = "Name of the Container Group"
}

variable "location" {
  type        = string
  description = "Location of the resources"
}

variable "tags" {
  type        = map(string)
  description = "Tags to be applied for all resources"
  default     = {}
}

variable "rgname" {
  type        = string
  description = "Resource Group Name"
}

variable "subnetID" {
  type        = list(string)
  description = "List of the subnets ID(s)"
}

variable "lawID" {
  type        = string
  description = "Log Analytics Workspace ID"
}

variable "lawKey" {
  type        = string
  description = "Log Analytics workspace Key"
  sensitive   = true
}

variable "dockerUser" {
  type        = string
  description = "Username of the Azure container registry user"
  sensitive   = true
}

variable "registryURL" {
  type        = string
  description = "Docker registry URL"
}

variable "dockerPassword" {
  type        = string
  sensitive   = true
  description = "Container Registry Password"
}

variable "imageTag" {
  type        = string
  description = "Container Image Tag / Product Version"
}

variable "ipType" {
  type        = string
  description = "IP Address Type"
}
/*
variable "environmentVariables"{
    type = map(string)
    description = "Env variables of the containers"
    default = {}
}*/

variable "containerSpecs" {
  type = map(object({
    image                 = string,
    cpu                   = string,
    memory                = string,
    environment_variables = map(string),
    port                  = bool
    mount                 = bool
  }))
}

variable "containerList" {
  type        = list(string)
  description = "List of containers in the Group"
  default     = []
}

variable "containerPortSpecs" {
  type = map(object({
    port     = string,
    protocol = string
  }))
}

variable "containerVolumeSpecs" {
  type = map(object({
    name                 = string,
    mount_path           = string,
    share_name           = string,
    storage_account_name = string,
    storage_account_key  = string
  }))
  sensitive = true
}

variable "enableLogs" {
  type        = bool
  description = "Enable Logging through Log Analytics"
}

variable "solutionName" {
  type        = string
  description = "Solution Name - Used as prefix for the container group"
  default     = "inforiver"
}

variable "dnsServers" {
  type        = list(string)
  description = "Custom DNS Servers List"
  default     = ["168.63.129.16"]
}