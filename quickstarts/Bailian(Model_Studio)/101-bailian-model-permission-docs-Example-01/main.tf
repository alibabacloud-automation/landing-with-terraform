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
  default = "terraform-example-perm"
}

resource "alicloud_bailian_workspace" "default" {
  workspace_name = var.name
  service_site   = "global"
}

resource "alicloud_bailian_model_permission" "default" {
  workspace_id = alicloud_bailian_workspace.default.id
  models = [
    {
      model     = "qwen-plus"
      inference = true
      fine_tune = false
      deploy    = false
    },
    {
      model     = "qwen-max"
      inference = true
      fine_tune = true
      deploy    = false
    }
  ]
}