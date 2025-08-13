variable "scope" {
  type        = string
  description = "The resource on which role should be assigned"
}

variable "role" {
  type        = string
  description = "Role definition name"
}

variable "principal" {
  type        = string
  description = "The principal which needs access to the resources"
}

variable "principalType" {
  type        = string
  description = "Principal Type"
}