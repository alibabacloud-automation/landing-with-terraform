variable "name" {
  default = "tf-example"
}

data "alicloud_zones" "default" {
  available_resource_creation = "VSwitch"
}

resource "alicloud_vpc" "default" {
  vpc_name   = var.name
  cidr_block = "172.16.0.0/12"
}

resource "alicloud_vswitch" "default-a" {
  vpc_id       = alicloud_vpc.default.id
  cidr_block   = "172.16.0.0/21"
  zone_id      = data.alicloud_zones.default.zones.0.id
  vswitch_name = "${var.name}-a"
}

resource "alicloud_vswitch" "default-b" {
  vpc_id       = alicloud_vpc.default.id
  cidr_block   = "172.16.8.0/21"
  zone_id      = data.alicloud_zones.default.zones.1.id
  vswitch_name = "${var.name}-b"
}

resource "alicloud_hsm_cluster" "default" {
  cluster_name     = var.name
  vpc_id           = alicloud_vpc.default.id
  vswitch_id_list  = [alicloud_vswitch.default-a.id, alicloud_vswitch.default-b.id]
  instance_id_list = ["hsm-instance-id-1", "hsm-instance-id-2"]
  whitelist        = ["10.0.0.1", "10.0.0.2"]
}