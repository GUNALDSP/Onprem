variable "cacheName" {
  type        = string
  description = "Name of the Azure Redis Cache"
}

variable "rgname" {
  type        = string
  description = "Name of the Azure Redis Cache Resource Group"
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

variable "capacity" {
  type        = number
  description = "Capacity of the Cache: C -> 1to 6 & P -> 1 to 5"
}

variable "family" {
  type        = string
  description = "Family of the Cache: C-> Standard & Basic & P -> Premium"
}

variable "sku_name" {
  type        = string
  description = "SKU to use - Basic, Standard and Premium"
}

variable "minTLS" {
  type        = string
  description = "Minimum TLS version to use with Cache"
}

variable "adAuth" {
  type        = bool
  description = "Use Active Directory Authentication - true or false"
}

variable "memoryPolicy" {
  type        = string
  description = "Memory management policy to use (eviction policy)"
}

