provider "alicloud" {
  region = "cn-hangzhou"
}

resource "alicloud_eip_address" "default" {
}

resource "alicloud_cloud_firewall_asset" "default" {
  internet_address = alicloud_eip_address.default.ip_address
  ip_version       = "4"
}