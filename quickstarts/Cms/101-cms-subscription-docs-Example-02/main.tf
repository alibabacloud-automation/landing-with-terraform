terraform {
  required_providers {
    alicloud = {
      source = "aliyun/alicloud"
    }
  }
}

provider "alicloud" {
  region = "cn-hangzhou"
}

variable "name" {
  default = "terraform-example-cms-subscription-response-plan"
}

resource "alicloud_log_project" "default" {
  project_name = var.name
}

resource "alicloud_cms_workspace" "default" {
  workspace_name = var.name
  sls_project    = alicloud_log_project.default.project_name
}

resource "alicloud_cms_alert_webhook" "default" {
  name      = "${var.name}-receiver"
  url       = "https://example.invalid/cms-events"
  workspace = alicloud_cms_workspace.default.workspace_name
}

resource "alicloud_cms_event_notify_policy" "default" {
  workspace   = alicloud_cms_workspace.default.workspace_name
  name        = var.name
  description = "Response plan managed by Terraform"

  response_plan {
    repeat_notify_setting {
      end_incident_state = "resolved"
      repeat_interval    = "30"
    }
    auto_recover_seconds = "600"
  }

  notify_strategy {
    description                  = "Notify strategy for the response plan"
    ignore_restored_notification = false

    grouping_setting {
      grouping_keys = ["severity"]
      period_min    = "5"
      times         = "1"
      silence_sec   = "300"
    }

    routes {
      effect_time_range {
        time_zone            = "Asia/Shanghai"
        start_time_in_minute = "0"
        end_time_in_minute   = "1439"
        day_in_week          = ["1", "2", "3", "4", "5"]
      }

      channels {
        channel_type = "WEBHOOK"
        receivers    = [alicloud_cms_alert_webhook.default.id]
      }
    }
  }
}

resource "alicloud_cms_subscription" "default" {
  subscription_name = var.name
  workspace         = alicloud_cms_workspace.default.workspace_name
  description       = "Event subscription that references the response plan"

  pushing_setting {
    response_plan_id = alicloud_cms_event_notify_policy.default.response_plan_id
  }
}