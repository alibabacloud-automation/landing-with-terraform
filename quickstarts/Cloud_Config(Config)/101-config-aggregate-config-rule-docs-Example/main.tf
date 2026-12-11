terraform {
  required_version = ">= 1.2"

  required_providers {
    alicloud = {
      source = "aliyun/alicloud"
    }
    random = {
      source = "hashicorp/random"
    }
  }
}

resource "random_integer" "suffix" {
  min = 100000
  max = 999999
}

data "alicloud_config_aggregators" "example" {
  name_regex = "^tf-example-config-rules$"
  status     = "Normal"

  lifecycle {
    postcondition {
      condition     = length(self.ids) == 1
      error_message = "Select exactly one active Cloud Config account group dedicated to this example."
    }
  }
}

resource "alicloud_config_aggregate_config_rule" "default" {
  aggregate_config_rule_name = "contains-tag-${random_integer.suffix.result}"
  aggregator_id              = one(data.alicloud_config_aggregators.example.ids)
  config_rule_trigger_types  = "ConfigurationItemChangeNotification"
  source_owner               = "ALIYUN"
  source_identifier          = "contains-tag"
  risk_level                 = 1
  resource_types_scope       = ["ACS::ECS::Instance"]
  input_parameters = {
    key   = "example"
    value = "example"
  }
}