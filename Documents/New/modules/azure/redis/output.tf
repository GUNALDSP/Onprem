output "redisId" {
  value = azurerm_redis_cache.redis.id
}

output "redisHost" {
  value = azurerm_redis_cache.redis.hostname
}

output "redisPort" {
  value = azurerm_redis_cache.redis.ssl_port
}

output "redisPassword" {
  //value = var.adAuth == true ? "":azurerm_redis_cache.redis.primary_access_key
  value     = azurerm_redis_cache.redis.primary_access_key
  sensitive = true
}


