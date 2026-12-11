terraform {
  required_providers {
    alicloud = {
      source = "aliyun/alicloud"
    }
  }
}

variable "name" {
  default = "terraform-example"
}

resource "alicloud_ecs_plan_maintenance_window" "default" {
  plan_window_name           = var.name
  enable                     = true
  support_maintenance_action = "Redeploy"

  time_period = [{
    period_unit = "Daily"
    range_list = [{
      start_time = "01:00"
      end_time   = "03:00"
    }]
  }]

  scope = "All"

  min_maintenance_interval = 24

  timeouts {
    create = "10m"
    read   = "2m"
    update = "10m"
    delete = "10m"
  }
}