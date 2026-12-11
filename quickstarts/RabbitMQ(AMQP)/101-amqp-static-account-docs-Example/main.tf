terraform {
  required_providers {
    alicloud = {
      source = "aliyun/alicloud"
    }
  }
}

provider "alicloud" {
  region = "cn-shanghai"
}
variable "name" {
  default = "terraform-example"
}
variable "access_key" {
  default = "access_key"
}
variable "secret_key" {
  default = "secret_key"
}
resource "alicloud_vpc" "default" {
  vpc_name   = var.name
  cidr_block = "192.168.0.0/16"
}
resource "alicloud_vswitch" "default_e" {
  vpc_id     = alicloud_vpc.default.id
  zone_id    = "cn-shanghai-e"
  cidr_block = "192.168.0.0/24"
}
resource "alicloud_vswitch" "default_f" {
  vpc_id     = alicloud_vpc.default.id
  zone_id    = "cn-shanghai-f"
  cidr_block = "192.168.1.0/24"
}
resource "alicloud_security_group" "default" {
  vpc_id              = alicloud_vpc.default.id
  security_group_name = var.name
}
resource "alicloud_amqp_instance" "default" {
  instance_name          = var.name
  payment_type           = "PayAsYouGo"
  vpc_id                 = alicloud_vpc.default.id
  vswitch_ids            = [alicloud_vswitch.default_e.id, alicloud_vswitch.default_f.id]
  security_group_id      = alicloud_security_group.default.id
  serverless_charge_type = "onDemand"
}
resource "alicloud_amqp_static_account" "default" {
  instance_id = alicloud_amqp_instance.default.id
  access_key  = var.access_key
  secret_key  = var.secret_key
}