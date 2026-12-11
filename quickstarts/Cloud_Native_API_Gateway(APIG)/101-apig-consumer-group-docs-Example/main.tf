variable "name" {
  default = "terraform-example-consumer-group"
}

provider "alicloud" {
  region = "cn-hangzhou"
}

resource "alicloud_apig_consumer_group" "default" {
  name         = var.name
  description  = "consumer group for terraform example"
  gateway_type = "API"
}