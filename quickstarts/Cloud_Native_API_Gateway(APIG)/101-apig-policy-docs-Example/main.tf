terraform {
  required_providers {
    alicloud = {
      source = "aliyun/alicloud"
    }
  }
}

variable "name" {
  default = "terraform-example"
}

provider "alicloud" {
  region = "cn-hangzhou"
}

data "alicloud_vpcs" "default" {
  name_regex = "^default-NODELETING$"
}

data "alicloud_vswitches" "default" {
  vpc_id = data.alicloud_vpcs.default.ids.0
}

resource "alicloud_apig_gateway" "default" {
  network_access_config {
    type = "Internet"
  }
  zone_config {
    select_option = "Auto"
  }
  vpc {
    vpc_id = data.alicloud_vpcs.default.ids.0
  }
  vswitch {
    vswitch_id = data.alicloud_vswitches.default.ids.0
  }
  gateway_type = "API"
  payment_type = "PayAsYouGo"
  gateway_name = "${var.name}gw"
  spec         = "apigw.small.x1"
}

resource "alicloud_apig_service" "default" {
  service_name = "${var.name}svc"
  source_type  = "DNS"
  gateway_id   = alicloud_apig_gateway.default.id
  addresses    = ["httpbin.org:8080"]
}

resource "alicloud_apig_policy" "default" {
  policy_name       = "${var.name}policy"
  policy_class_name = "ServiceTls"
  policy_config     = "{\"enable\":true,\"mode\":\"SIMPLE\",\"sni\":\"aaaa\"}"
}

# A ServiceTls policy mounted on a GatewayService is environment-independent:
# the service reports the attachment's environmentId as "*", covering every
# environment of the gateway.
resource "alicloud_apig_policy_attachment" "default" {
  policy_id            = alicloud_apig_policy.default.id
  gateway_id           = alicloud_apig_gateway.default.id
  environment_id       = "*"
  attach_resource_id   = alicloud_apig_service.default.id
  attach_resource_type = "GatewayService"
}