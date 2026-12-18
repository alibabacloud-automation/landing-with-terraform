## Introduction

This example is used to create a `alicloud_ros_stack_instances` resource.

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
| [alicloud_ros_stack_group.default](https://registry.terraform.io/providers/aliyun/alicloud/latest/docs/resources/ros_stack_group) | resource |
| [alicloud_ros_stack_instances.self_managed](https://registry.terraform.io/providers/aliyun/alicloud/latest/docs/resources/ros_stack_instances) | resource |
| [alicloud_account.this](https://registry.terraform.io/providers/aliyun/alicloud/latest/docs/data-sources/account) | data source |
| [alicloud_ros_regions.default](https://registry.terraform.io/providers/aliyun/alicloud/latest/docs/data-sources/ros_regions) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_name"></a> [name](#input\_name) | n/a | `string` | `"tf-example-si"` | no |
<!-- END_TF_DOCS -->
