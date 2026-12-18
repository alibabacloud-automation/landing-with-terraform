## Introduction

This example is used to create a `alicloud_polardb_network_channel` resource.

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
| [alicloud_polardb_network_channel.default](https://registry.terraform.io/providers/aliyun/alicloud/latest/docs/resources/polardb_network_channel) | resource |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_source_db_cluster_id"></a> [source\_db\_cluster\_id](#input\_source\_db\_cluster\_id) | ID of the existing source PolarDB cluster. | `string` | n/a | yes |
| <a name="input_target_ip"></a> [target\_ip](#input\_target\_ip) | IP address of the target database inside the VPC. | `string` | n/a | yes |
| <a name="input_target_vpc_id"></a> [target\_vpc\_id](#input\_target\_vpc\_id) | ID of the VPC the target endpoint resides in. | `string` | n/a | yes |
<!-- END_TF_DOCS -->
