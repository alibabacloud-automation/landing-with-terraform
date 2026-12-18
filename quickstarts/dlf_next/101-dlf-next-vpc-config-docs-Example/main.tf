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

resource "alicloud_vpc" "default" {
  vpc_name   = "tf-dlf-vpc"
  cidr_block = "172.16.0.0/12"
}

resource "alicloud_dlf_next_vpc_config" "default" {
  vpc_id = alicloud_vpc.default.id

  extended_options = {
    key1 = "value1"
  }

  timeouts {
    create = "5m"
    read   = "1m"
    update = "5m"
    delete = "5m"
  }
}