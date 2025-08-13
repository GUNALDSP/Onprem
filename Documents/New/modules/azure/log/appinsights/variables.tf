variable "name" {
  type        = string
  description = "Name of the Diagnostics Configuration"
}

variable "appId" {
  type        = string
  description = "ID of the Application Service"
}

variable "lawId" {
  type        = string
  description = "Log Analytics workspace ID"
}

variable "appLogSpecs" {
  type        = list(string)
  description = "Enabled App Logs"
}