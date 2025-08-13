variable "rgname" {
  type        = string
  description = "Resource group of the Database"
}

variable "sqlServerName" {
  type        = string
  description = "Name of the SQL Server"
}

variable "sqlDBName" {
  type        = string
  description = "Name of the SQL DB"
}

variable "dbadmin" {
  type        = string
  description = "Default Admin User of the SQL Server"
  sensitive   = true
}

variable "dbpassword" {
  type        = string
  description = "Password of the Admin User"
  sensitive   = true
}

variable "sqlVersion" {
  type        = string
  description = "Version of the SQL Server"
}

variable "location" {
  type        = string
  description = "SQL Server Region"
}

variable "tags" {
  type        = map(string)
  description = "Tags to be applied for all resources"
  default     = {}
}

variable "dbSKU" {
  type        = string
  description = "SKU of the SQL Database"
}

variable "dbSize" {
  type        = number
  description = "Initial size of the Database"
}

variable "dbLicense" {
  type        = string
  description = "Database License Type"
}

variable "dbStorageType" {
  type        = string
  description = "Database Backup Storage Replication Type"
}