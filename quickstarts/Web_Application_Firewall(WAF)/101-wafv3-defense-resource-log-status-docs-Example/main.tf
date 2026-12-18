data "alicloud_wafv3_instances" "default" {}

locals {
  create_alb = length(data.alicloud_wafv3_instances.default.ids) > 0
}

data "alicloud_alb_zones" "default" {
  count = local.create_alb ? 1 : 0
}

resource "alicloud_vpc" "default" {
  count      = local.create_alb ? 1 : 0
  vpc_name   = "tf-wafv3-log-status-example"
  cidr_block = "192.168.0.0/16"
}

resource "alicloud_vswitch" "zone_a" {
  count        = local.create_alb ? 1 : 0
  vswitch_name = "tf-wafv3-log-status-example-a"
  vpc_id       = alicloud_vpc.default[0].id
  cidr_block   = "192.168.0.0/18"
  zone_id      = data.alicloud_alb_zones.default[0].zones.0.id
}

resource "alicloud_vswitch" "zone_b" {
  count        = local.create_alb ? 1 : 0
  vswitch_name = "tf-wafv3-log-status-example-b"
  vpc_id       = alicloud_vpc.default[0].id
  cidr_block   = "192.168.128.0/18"
  zone_id      = data.alicloud_alb_zones.default[0].zones.1.id
}

resource "alicloud_alb_load_balancer" "default" {
  count                  = local.create_alb ? 1 : 0
  load_balancer_edition  = "StandardWithWaf"
  address_type           = "Internet"
  vpc_id                 = alicloud_vpc.default[0].id
  address_allocated_mode = "Fixed"
  load_balancer_name     = "tf-wafv3-log-status-example"

  load_balancer_billing_config {
    pay_type = "PayAsYouGo"
  }

  zone_mappings {
    vswitch_id = alicloud_vswitch.zone_a[0].id
    zone_id    = alicloud_vswitch.zone_a[0].zone_id
  }

  zone_mappings {
    vswitch_id = alicloud_vswitch.zone_b[0].id
    zone_id    = alicloud_vswitch.zone_b[0].zone_id
  }
}

resource "alicloud_alb_server_group" "default" {
  count             = local.create_alb ? 1 : 0
  server_group_name = "tf-wafv3-log-status-example"
  vpc_id            = alicloud_vpc.default[0].id
  protocol          = "HTTP"

  health_check_config {
    health_check_enabled = false
  }

  sticky_session_config {
    sticky_session_enabled = false
  }
}

resource "alicloud_alb_listener" "default" {
  count             = local.create_alb ? 1 : 0
  load_balancer_id  = alicloud_alb_load_balancer.default[0].id
  listener_protocol = "HTTP"
  listener_port     = 80

  default_actions {
    type = "ForwardGroup"

    forward_group_config {
      server_group_tuples {
        server_group_id = alicloud_alb_server_group.default[0].id
      }
    }
  }
}

data "alicloud_wafv3_defense_resources" "default" {
  count         = local.create_alb ? 1 : 0
  instance_id   = data.alicloud_wafv3_instances.default.ids[0]
  product       = "alb"
  resource_like = alicloud_alb_listener.default[0].load_balancer_id
}

resource "alicloud_wafv3_defense_resource_log_status" "default" {
  count       = local.create_alb ? 1 : 0
  instance_id = data.alicloud_wafv3_instances.default.ids[0]
  resource    = one([for resource in data.alicloud_wafv3_defense_resources.default[0].resources : resource.resource])
  status      = true
}