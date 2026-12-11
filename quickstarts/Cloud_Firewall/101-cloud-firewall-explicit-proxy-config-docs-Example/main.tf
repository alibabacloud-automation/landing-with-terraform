provider "alicloud" {
  region = "cn-hangzhou"
}

variable "name" {
  default = "terraform-example"
}

resource "alicloud_cloud_firewall_explicit_proxy_config" "default" {
  config_name            = var.name
  default_action         = "DENY"
  app_id_enabled         = true
  description            = var.name
  header_rewrite_enabled = true

  header_rewrite_rules {
    type         = "ADD"
    header_name  = "X-Terraform-Example"
    header_value = "added-by-terraform"
  }
}