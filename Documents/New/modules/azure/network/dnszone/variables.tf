variable "dnsZone" {
  type        = string
  description = "Private DNS Zone Name"
}

variable "rgname" {
  type        = string
  description = "Resource group of the VNET"
}

variable "vnetId" {
  type        = string
  description = "Virtual Network ID"
}

variable "tags" {
  type        = map(string)
  description = "Tags to be applied for all resources"
  default     = {}
}

variable "dnsService" {
  type        = string
  description = "DNS Zone name - service identification key"
}