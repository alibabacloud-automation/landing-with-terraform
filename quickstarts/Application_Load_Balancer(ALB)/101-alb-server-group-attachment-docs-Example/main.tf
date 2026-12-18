provider "alicloud" {
  region = "cn-hangzhou"
}

variable "name" {
  default = "tf_example"
}

data "alicloud_zones" "default" {
  available_resource_creation = "VSwitch"
}

resource "alicloud_vpc" "default" {
  vpc_name   = var.name
  cidr_block = "10.4.0.0/16"
}

resource "alicloud_vswitch" "default" {
  vswitch_name = var.name
  vpc_id       = alicloud_vpc.default.id
  cidr_block   = "10.4.0.0/24"
  zone_id      = data.alicloud_zones.default.zones.0.id
}

resource "alicloud_alb_server_group" "default" {
  server_group_name = var.name
  server_group_type = "Ip"
  vpc_id            = alicloud_vpc.default.id
  sticky_session_config {
    sticky_session_enabled = "false"
  }
  health_check_config {
    health_check_enabled = "false"
  }
  # The attachment below owns the group's backend servers.
  lifecycle {
    ignore_changes = [servers]
  }
}

resource "alicloud_alb_server_group_attachment" "default" {
  server_group_id = alicloud_alb_server_group.default.id
  server_type     = "Ip"
  # The add API requires the VPC to contain an available vSwitch, so the
  # backend IP is taken from the vSwitch's CIDR block. Referencing it also
  # orders the graph: the vSwitch is created before the attach and kept
  # alive until the detach.
  server_id         = cidrhost(alicloud_vswitch.default.cidr_block, 2)
  port              = 80
  weight            = 10
  description       = var.name
  remote_ip_enabled = false
}