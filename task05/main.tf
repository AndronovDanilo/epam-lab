locals {
  common_tags = {
    Creator = var.student_email
  }

  ip_restrictions = [
    {
      name       = var.app_allow_ip_rule
      priority   = 100
      action     = "Allow"
      ip_address = "${var.allowed_ip_address}/32"
    },
    {
      name        = var.app_allow_tag_rule
      priority    = 200
      action      = "Allow"
      service_tag = "AzureTrafficManager"
    }
  ]
}

module "resource_groups" {
  source   = "./modules/resource_group"
  for_each = var.resource_groups

  name     = each.value.name
  location = each.value.location
  tags     = local.common_tags
}

module "app_service_plans" {
  source   = "./modules/app_service_plan"
  for_each = var.app_service_plans

  name                = each.value.name
  resource_group_name = module.resource_groups[each.value.rg_key].name
  location            = module.resource_groups[each.value.rg_key].location
  sku_name            = each.value.sku_name
  worker_count        = each.value.worker_count
  tags                = local.common_tags
}

module "app_services" {
  source   = "./modules/app_service"
  for_each = var.app_services

  name                = each.value.name
  resource_group_name = module.resource_groups[each.value.rg_key].name
  location            = module.resource_groups[each.value.rg_key].location
  service_plan_id     = module.app_service_plans[each.value.asp_key].id
  ip_restrictions     = local.ip_restrictions
  tags                = local.common_tags
}

module "traffic_manager" {
  source = "./modules/traffic_manager"

  name                   = var.traffic_manager.name
  resource_group_name    = module.resource_groups[var.traffic_manager.rg_key].name
  traffic_routing_method = var.traffic_manager.routing_method
  endpoints              = { for k, app in module.app_services : app.name => app.id }
  tags                   = local.common_tags
}
