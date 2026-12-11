provider "alicloud" {
  region = "cn-hangzhou"
}

data "alicloud_instances" "default" {
  name_regex = "^cfw-asset-ipv6-example$"
}

data "alicloud_vpc_ipv6_addresses" "default" {
  associated_instance_id = data.alicloud_instances.default.instances.0.id
  status                 = "Available"
}

resource "alicloud_cloud_firewall_asset" "default" {
  internet_address = data.alicloud_vpc_ipv6_addresses.default.addresses.0.ipv6_address
  ip_version       = "6"
}