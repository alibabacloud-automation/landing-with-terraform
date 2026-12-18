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

data "alicloud_caller_identity" "current" {}

data "alicloud_dlf_next_catalogs" "default" {}

locals {
  running_catalogs = [for catalog in data.alicloud_dlf_next_catalogs.default.catalogs : catalog if catalog.status == "RUNNING"]
}

resource "alicloud_dlf_next_permission" "table" {
  catalog_id            = local.running_catalogs[0].catalog_id
  principal             = data.alicloud_caller_identity.current.arn
  resource_type         = "TABLE"
  database              = "analytics"
  table                 = "events"
  access                = "SELECT"
  row_filter_expression = "region IS NOT NULL"
}