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

provider "alicloud" {
  region = "cn-hangzhou"
}

data "alicloud_caller_identity" "current" {}

resource "alicloud_dlf_next_catalog" "default" {
  name = var.name
  type = "PAIMON"
}

resource "alicloud_dlf_next_permission" "default" {
  catalog_id    = alicloud_dlf_next_catalog.default.catalog_id
  principal     = data.alicloud_caller_identity.current.arn
  resource_type = "CATALOG"
  access        = "SELECT"

  expire_time = "2027-01-01T00:00:00Z"

  timeouts {
    create = "5m"
    read   = "1m"
    update = "5m"
    delete = "5m"
  }
}

output "permission_id" {
  value = alicloud_dlf_next_permission.default.id
}