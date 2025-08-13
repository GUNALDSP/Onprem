variable "keyvaultId" {
  type        = string
  description = "KeyVault in which secrets should be added"
}

variable "vaultSecrets" {
  type        = map(string)
  description = "KayVault Secrets as Key Value Pairs"
  default     = {}
}
