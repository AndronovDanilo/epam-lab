resource "random_password" "redis" {
  length  = 16
  special = false
}

resource "azurerm_container_group" "this" {
  name                = var.name
  location            = var.location
  resource_group_name = var.resource_group_name
  ip_address_type     = "Public"
  dns_name_label      = var.name
  os_type             = "Linux"
  sku                 = var.sku
  tags                = var.tags

  container {
    name     = "redis"
    image    = "mcr.microsoft.com/cbl-mariner/base/redis:6-cm2.0"
    cpu      = "0.5"
    memory   = "1.5"
    commands = ["redis-server", "--protected-mode", "no", "--requirepass", random_password.redis.result]

    ports {
      port     = 6379
      protocol = "TCP"
    }
  }
}

resource "azurerm_key_vault_secret" "redis_hostname" {
  name         = var.redis_hostname_secret_name
  value        = azurerm_container_group.this.fqdn
  key_vault_id = var.key_vault_id
}

resource "azurerm_key_vault_secret" "redis_password" {
  name         = var.redis_password_secret_name
  value        = random_password.redis.result
  key_vault_id = var.key_vault_id
}
