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

resource "alicloud_sandbox_team" "default" {
  team_name   = "terraform-example-team"
  plan        = "std"
  description = "managed by terraform"
}