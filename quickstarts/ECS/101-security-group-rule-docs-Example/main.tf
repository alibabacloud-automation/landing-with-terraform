terraform {
  required_providers {
    alicloud = {
      source = "aliyun/alicloud"
    }
  }
}

resource "alicloud_vpc" "example" {
  vpc_name   = "example-https"
  cidr_block = "192.168.0.0/16"
}

resource "alicloud_security_group" "default" {
  security_group_name = "example-https"
  vpc_id              = alicloud_vpc.example.id
}

resource "alicloud_security_group_rule" "https" {
  type              = "ingress"
  ip_protocol       = "tcp"
  nic_type          = "intranet"
  policy            = "accept"
  port_range        = "443/443"
  priority          = 1
  security_group_id = alicloud_security_group.default.id
  cidr_ip           = alicloud_vpc.example.cidr_block
}