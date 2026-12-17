locals {
  rg_name        = format("%s-rg", var.name_prefix)
  sa_name        = format("%ssa", lower(replace(var.name_prefix, "-", "")))
  keyvault_name  = format("%s-kv", var.name_prefix)
  redis_aci_name = format("%s-redis-ci", var.name_prefix)
  acr_name       = format("%scr", lower(replace(var.name_prefix, "-", "")))
  aca_env_name   = format("%s-cae", var.name_prefix)
  aca_name       = format("%s-ca", var.name_prefix)
  aks_name       = format("%s-aks", var.name_prefix)

  common_tags = {
    Creator = var.student_email
  }
}
