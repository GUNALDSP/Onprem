variable "storageName" {
  type        = string
  description = "Custom name for the storage account that hosts the fileshare and blob"
}

variable "replication_type" {
  type        = string
  description = "Replication type for Azure Storage account"
}

variable "location" {
  type        = string
  description = "Location of the resources"
}

variable "rgname" {
  type        = string
  description = "Resource Group Name"
}

variable "hnsFlag" {
  type        = bool
  description = "HNS enablement flag"
}

variable "tags" {
  type        = map(string)
  description = "Tags to be applied for all resources"
  default     = {}
}

variable "blobContainer" {
  type        = string
  description = "Name of the Blob container to be created"
}

variable "fileShare" {
  type        = string
  description = "Name of the FileShare"
}

variable "fileQuota" {
  type        = number
  description = "Size of the fileshare"
}