terraform {
  required_providers {
    alicloud = {
      source = "aliyun/alicloud"
    }
  }
}

resource "alicloud_config_rule" "default" {
  description               = "Check that ECS instances have the Environment tag set to production."
  source_owner              = "ALIYUN"
  source_identifier         = "contains-tag"
  risk_level                = 1
  config_rule_trigger_types = "ConfigurationItemChangeNotification"
  resource_types_scope      = ["ACS::ECS::Instance"]
  rule_name                 = "contains-tag-example"
  input_parameters = {
    key   = "Environment"
    value = "production"
  }
}