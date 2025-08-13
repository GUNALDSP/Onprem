variable "lawName" {
  type        = string
  description = "Log Analytics Workspace Name"
}

variable "rgname" {
  type        = string
  description = "Resource Group Name of the Log Analytics Workspace"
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

variable "lawSKU" {
  type        = string
  description = "Log Analytics workspace SKU"
}

variable "retentionDays" {
  type        = number
  description = "Minimum Log retention days"
}