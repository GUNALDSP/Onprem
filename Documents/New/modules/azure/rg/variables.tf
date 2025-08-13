variable "rgname" {
  type        = string
  description = "Resource Group Name"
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