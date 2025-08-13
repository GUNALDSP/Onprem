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

variable "name" {
  type        = string
  description = "Name of the Private End Point"
}

variable "subnetId" {
  type        = string
  description = "Subnet ID where the PEP should be created"
}

variable "dnsZoneId" {
  type        = list(string)
  description = "DNS Zone ID of the private DNS Zone"
}

variable "resourceId" {
  type        = string
  description = "Resource ID of the target resource"
}

variable "subresource" {
  type        = list(string)
  description = "Subresource to which PEP should be created"
}