terraform {
  required_providers {
    alicloud = {
      source = "aliyun/alicloud"
    }
    random = {
      source = "hashicorp/random"
    }
  }
}

resource "random_id" "example" {
  byte_length = 4
}

resource "alicloud_cms_monitor_group" "example" {
  monitor_group_name = "tf-example-monitor-${random_id.example.hex}"
}

resource "alicloud_resource_manager_resource_group" "example" {
  resource_group_name = "tf-example-cms-${random_id.example.hex}"
  display_name        = "CMS example ${random_id.example.hex}"
}

resource "alicloud_cms_alarm_contact_group" "example" {
  alarm_contact_group_name = "tf-example-cms-${random_id.example.hex}"
}

resource "alicloud_cms_monitor_group" "resource_group" {
  contact_groups      = [alicloud_cms_alarm_contact_group.example.id]
  resource_group_id   = alicloud_resource_manager_resource_group.example.id
  resource_group_name = alicloud_resource_manager_resource_group.example.resource_group_name
  tags = {
    Created = "TF"
    For     = "Acceptance-example"
  }
}