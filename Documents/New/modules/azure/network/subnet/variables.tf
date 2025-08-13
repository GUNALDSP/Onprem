variable "subnetName" {
  type        = string
  description = "Name of the Subnet"
}

variable "vnetName" {
  type        = string
  description = "Virtual Network Name"
}

variable "rgname" {
  type        = string
  description = "Resource group of the VNET"
}

variable "cidr" {
  type        = list(string)
  description = "CIDR range for the Subnet"
}

variable "serviceDelegation" {
  type        = bool
  description = "Service delegation Status"
}

variable "delegationName" {
  type        = string
  description = "Service Delegation Type"
}

variable "delegationActions" {
  type        = list(string)
  description = "Service delegation actions"
}

