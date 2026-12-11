variable "name" {
  default = "terraform-example"
}

resource "alicloud_ecs_plan_maintenance_window" "default" {
  plan_window_name           = var.name
  enable                     = true
  support_maintenance_action = "PerformanceImpact"

  time_period = [{
    period_unit = "Weekly"
    range_list = [{
      start_time = "Monday,01:00"
      end_time   = "Monday,03:00"
    }]
  }]

  scope = "Tag"
  tags = [{
    key   = "Environment"
    value = "Production"
  }]
}