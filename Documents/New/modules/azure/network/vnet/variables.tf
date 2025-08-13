variable "vnetName" {
  type        = string
  description = "Virtual Network Name"
}

variable "rgname" {
  type        = string
  description = "Resource group of the VNET"
}

variable "tags" {
  type        = map(string)
  description = "Tags to be applied for all resources"
  default     = {}
}

variable "location" {
  type        = string
  description = "Location of the resources"
}

variable "cidr" {
  type        = list(string)
  description = "CIDR range for the VNET"
}

variable "dnsServers" {
  type        = list(string)
  description = "List of Custom DNS Servers"
}