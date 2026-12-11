terraform {
  required_providers {
    alicloud = {
      source = "aliyun/alicloud"
    }
  }
}

resource "random_integer" "default" {
  max = 99999
  min = 10000
}

data "alicloud_account" "current" {}

locals {
  bucket_name = "example-policy-${random_integer.default.result}"
}

resource "alicloud_oss_bucket" "bucket-policy" {
  bucket = local.bucket_name
  policy = jsonencode({
    Version = "1"
    Statement = [{
      Effect    = "Allow"
      Principal = [data.alicloud_account.current.id]
      Action    = ["oss:GetObject"]
      Resource  = ["acs:oss:*:${data.alicloud_account.current.id}:${local.bucket_name}/reports/*"]
    }]
  })
}

resource "alicloud_oss_bucket_acl" "default" {
  bucket = alicloud_oss_bucket.bucket-policy.bucket
  acl    = "private"
}