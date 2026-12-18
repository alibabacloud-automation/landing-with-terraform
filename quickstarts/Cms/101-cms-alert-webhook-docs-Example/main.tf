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
  default = "terraform-example-cms-webhook"
}

resource "alicloud_log_project" "default" {
  project_name = var.name
}

resource "alicloud_cms_workspace" "default" {
  workspace_name = var.name
  sls_project    = alicloud_log_project.default.project_name
}

resource "alicloud_cms_alert_webhook" "default" {
  name         = var.name
  url          = "https://example.invalid/cms-events"
  workspace    = alicloud_cms_workspace.default.workspace_name
  method       = "POST"
  content_type = "JSON"
  headers = {
    X-Event-Source = "terraform"
  }
  lang = "zh_CN"
}

output "webhook_id" {
  value = alicloud_cms_alert_webhook.default.id
}