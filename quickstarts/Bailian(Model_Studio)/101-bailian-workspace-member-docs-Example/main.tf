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
  default = "terraform-example"
}

resource "alicloud_bailian_workspace_member" "default" {
  account_name  = var.name
  org_role_code = "ORG_MEMBER"
  spec_type     = "standard"
}