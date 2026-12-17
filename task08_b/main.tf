resource "azurerm_resource_group" "rg" {
  name     = local.rg_name
  location = var.location
  tags     = local.common_tags
}

module "storage" {
  source = "./modules/storage"

  name                = local.sa_name
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  replication_type    = var.sa_replication_type
  container_name      = var.sa_container_name
  source_dir          = "${path.module}/application"
  archive_output_path = "${path.module}/app.tar.gz"
  tags                = local.common_tags
}

module "keyvault" {
  source = "./modules/keyvault"

  name                = local.keyvault_name
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  sku_name            = var.keyvault_sku
  tags                = local.common_tags
}

module "aci_redis" {
  source = "./modules/aci_redis"

  name                       = local.redis_aci_name
  location                   = azurerm_resource_group.rg.location
  resource_group_name        = azurerm_resource_group.rg.name
  sku                        = var.redis_aci_sku
  key_vault_id               = module.keyvault.id
  redis_hostname_secret_name = var.redis_hostname_secret_name
  redis_password_secret_name = var.redis_password_secret_name
  tags                       = local.common_tags

  depends_on = [module.keyvault]
}

module "acr" {
  source = "./modules/acr"

  name                 = local.acr_name
  location             = azurerm_resource_group.rg.location
  resource_group_name  = azurerm_resource_group.rg.name
  sku                  = var.acr_sku
  image_name           = var.image_name
  image_tag            = var.image_tag
  context_path         = module.storage.blob_url
  context_access_token = module.storage.sas_token
  tags                 = local.common_tags

  depends_on = [module.storage]
}

module "aca" {
  source = "./modules/aca"

  name                      = local.aca_name
  env_name                  = local.aca_env_name
  location                  = azurerm_resource_group.rg.location
  resource_group_name       = azurerm_resource_group.rg.name
  env_workload_profile_type = var.aca_env_workload_profile_type
  workload_profile_type     = var.aca_workload_profile_type
  acr_id                    = module.acr.id
  acr_login_server          = module.acr.login_server
  image_name                = var.image_name
  image_tag                 = var.image_tag
  key_vault_id              = module.keyvault.id
  tenant_id                 = module.keyvault.tenant_id
  redis_hostname_secret_id  = module.aci_redis.redis_hostname_secret_id
  redis_password_secret_id  = module.aci_redis.redis_password_secret_id
  tags                      = local.common_tags

  depends_on = [module.acr, module.aci_redis, module.keyvault]
}

module "aks" {
  source = "./modules/aks"

  name                = local.aks_name
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  node_pool_name      = var.aks_node_pool_name
  node_pool_count     = var.aks_node_pool_count
  node_pool_size      = var.aks_node_pool_size
  node_pool_disk_type = var.aks_node_pool_disk_type
  acr_id              = module.acr.id
  key_vault_id        = module.keyvault.id
  tenant_id           = module.keyvault.tenant_id
  tags                = local.common_tags

  depends_on = [module.acr, module.keyvault]
}

module "k8s" {
  source = "./modules/k8s"

  secret_provider_template_path = "${path.module}/k8s-manifests/secret-provider.yaml.tftpl"
  deployment_template_path      = "${path.module}/k8s-manifests/deployment.yaml.tftpl"
  service_manifest_path         = "${path.module}/k8s-manifests/service.yaml"
  aks_kv_access_identity_id     = module.aks.kv_access_identity_id
  kv_name                       = module.keyvault.name
  redis_url_secret_name         = var.redis_hostname_secret_name
  redis_password_secret_name    = var.redis_password_secret_name
  tenant_id                     = module.keyvault.tenant_id
  acr_login_server              = module.acr.login_server
  image_name                    = var.image_name
  image_tag                     = var.image_tag

  depends_on = [module.aks, module.acr, module.aci_redis]
}
