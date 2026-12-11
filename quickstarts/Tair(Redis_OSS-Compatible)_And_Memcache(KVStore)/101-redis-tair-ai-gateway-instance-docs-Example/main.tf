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
  default = "terraform-example"
}

resource "alicloud_vpc" "default" {
  vpc_name   = var.name
  cidr_block = "172.16.0.0/12"
}

resource "alicloud_vswitch" "default" {
  vpc_id     = alicloud_vpc.default.id
  zone_id    = "cn-hangzhou-j"
  cidr_block = cidrsubnet(alicloud_vpc.default.cidr_block, 8, 4)

  timeouts {
    delete = "40m"
  }
}

resource "alicloud_redis_tair_ai_gateway_instance" "default" {
  gateway_name = var.name
  gateway_type = "aigw.std.2"
  charge_type  = "PostPaid"
  zone_id      = "cn-hangzhou-j"
  vpc_id       = alicloud_vpc.default.id
  v_switch_id  = alicloud_vswitch.default.id
}