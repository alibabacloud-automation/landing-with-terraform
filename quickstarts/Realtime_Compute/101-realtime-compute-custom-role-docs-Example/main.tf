terraform {
  required_providers {
    alicloud = {
      source = "aliyun/alicloud"
    }
  }
}

variable "vvp_workspace_id" {
  description = "Workspace ID of the Realtime Compute workspace that owns the namespace; for a workspace created by alicloud_realtime_compute_vvp_instance this is its resource_id attribute"
}

variable "vvp_namespace" {
  description = "Name of the project namespace that owns the custom role"
}

variable "policy_ids" {
  description = "IDs of the policies granted directly to the custom role"
  type        = set(string)
}

resource "alicloud_realtime_compute_custom_role" "default" {
  workspace         = var.vvp_workspace_id
  namespace         = var.vvp_namespace
  role_name         = "terraform-example-role"
  description       = "Custom role managed by Terraform"
  policy_ids        = var.policy_ids
  denied_policy_ids = []
}