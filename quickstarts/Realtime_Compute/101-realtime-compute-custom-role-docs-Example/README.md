## Introduction

This example is used to create a `alicloud_realtime_compute_custom_role` resource.

<!-- BEGIN_TF_DOCS -->
## Providers

| Name | Version |
|------|---------|
| <a name="provider_alicloud"></a> [alicloud](#provider\_alicloud) | n/a |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [alicloud_realtime_compute_custom_role.default](https://registry.terraform.io/providers/aliyun/alicloud/latest/docs/resources/realtime_compute_custom_role) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_policy_ids"></a> [policy\_ids](#input\_policy\_ids) | IDs of the policies granted directly to the custom role | `set(string)` | n/a | yes |
| <a name="input_vvp_namespace"></a> [vvp\_namespace](#input\_vvp\_namespace) | Name of the project namespace that owns the custom role | `any` | n/a | yes |
| <a name="input_vvp_workspace_id"></a> [vvp\_workspace\_id](#input\_vvp\_workspace\_id) | Workspace ID of the Realtime Compute workspace that owns the namespace; for a workspace created by alicloud\_realtime\_compute\_vvp\_instance this is its resource\_id attribute | `any` | n/a | yes |
<!-- END_TF_DOCS -->
