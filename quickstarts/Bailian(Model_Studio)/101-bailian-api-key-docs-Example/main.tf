terraform {
  required_providers {
    alicloud = {
      source = "aliyun/alicloud"
    }
  }
}

provider "alicloud" {
  region = "cn-beijing"
}

variable "name" {
  default = "terraform-example-apikey"
}

resource "alicloud_bailian_workspace" "default" {
  workspace_name = var.name
  service_site   = "global"
}

resource "alicloud_bailian_api_key" "default" {
  workspace_id      = alicloud_bailian_workspace.default.id
  description       = var.name
  auth_type         = "Custom"
  access_ips        = ["10.0.0.0/8"]
  allow_all_models  = false
  accessible_models = ["qwen-plus"]
}