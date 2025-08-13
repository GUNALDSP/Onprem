variable "location" {
  type        = string
  description = "Region in which ASP should be hosted"
}

variable "aspName" {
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

variable "aspSKU" {
  type        = string
  description = "SKU to be used by the ASP"
}

variable "aspOS" {
  type        = string
  description = "Operating System to be used by the ASP"
}

variable "appWorkerCount" {
  type        = number
  description = "Total number of worker instances to be assigned"
}