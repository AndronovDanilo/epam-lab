student_email      = "danylo_andronov@epam.com"
allowed_ip_address = "18.153.146.156"
app_allow_ip_rule  = "allow-ip"
app_allow_tag_rule = "allow-tm"

resource_groups = {
  rg1 = {
    name     = "cmaz-19ssvn02-mod5-rg-01"
    location = "East US"
  }
  rg2 = {
    name     = "cmaz-19ssvn02-mod5-rg-02"
    location = "West Europe"
  }
  rg3 = {
    name     = "cmaz-19ssvn02-mod5-rg-03"
    location = "Central US"
  }
}

app_service_plans = {
  asp1 = {
    name         = "cmaz-19ssvn02-mod5-asp-01"
    rg_key       = "rg1"
    sku_name     = "S1"
    worker_count = 2
  }
  asp2 = {
    name         = "cmaz-19ssvn02-mod5-asp-02"
    rg_key       = "rg2"
    sku_name     = "S1"
    worker_count = 1
  }
}

app_services = {
  app1 = {
    name    = "cmaz-19ssvn02-mod5-app-01"
    rg_key  = "rg1"
    asp_key = "asp1"
  }
  app2 = {
    name    = "cmaz-19ssvn02-mod5-app-02"
    rg_key  = "rg2"
    asp_key = "asp2"
  }
}

traffic_manager = {
  name           = "cmaz-19ssvn02-mod5-traf"
  rg_key         = "rg3"
  routing_method = "Performance"
}
