variable "keyvaultName" {
  type        = string
  description = "Custom name for the KeyVault"
}

variable "location" {
  type        = string
  description = "Location of the resources"
}

variable "rgname" {
  type        = string
  description = "Resource Group Name"
}

variable "tags" {
  type        = map(string)
  description = "Tags to be applied for all resources"
  default     = {}
}

variable "secrets" {
  type        = map(string)
  description = "Secrets to be added to the KeyVault"
  default     = {}
}

variable "publicNetwork" {
  type        = bool
  description = "Public Network Access Enabled"
}

variable "sku_name" {
  type        = string
  description = "Default SKU for the KeyVault"
}

variable "rbacAuth" {
  type        = bool
  description = "Use RBAC Auth for KeyVault"
}