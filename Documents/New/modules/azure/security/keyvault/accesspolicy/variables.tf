variable "keyvaultID" {
  type        = string
  description = "Key Vault Resource ID"
}

variable "tenantID" {
  type        = string
  description = "Key Vault Tenant ID"
}

variable "objectID" {
  type        = string
  description = "Object Id of the service principal"
}

variable "permissions" {
  type        = list(string)
  description = "Key Vault Resource ID"
  default     = ["Get", "List"]
}
