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

resource "alicloud_dlf_next_permission" "masking" {
  catalog_id    = local.running_catalogs[0].catalog_id
  principal     = data.alicloud_caller_identity.current.arn
  resource_type = "COLUMN_MASKING"
  database      = "analytics"
  table         = "events"
  access        = "COLUMN_MASKING"

  column_masking {
    column     = "phone"
    expression = "CONCAT('***-**-****')"
  }
}