resource "random_integer" "default" {
  max = 99999
  min = 10000
}

resource "alicloud_oss_bucket" "default" {
  bucket = "terraform-example-emr-spark-${random_integer.default.result}"
}

resource "alicloud_ram_role" "default" {
  role_name                   = "terraform-example-spark-role-${random_integer.default.result}"
  description                 = "Role trusted by EMR Serverless Spark"
  assume_role_policy_document = <<EOF
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": ["spark.emr-serverless.aliyuncs.com"]
      }
    }
  ],
  "Version": "1"
}
EOF
}

resource "alicloud_ram_role_policy_attachment" "default" {
  role_name   = alicloud_ram_role.default.role_name
  policy_name = "AliyunOSSFullAccess"
  policy_type = "System"
}

resource "alicloud_emr_serverless_spark_workspace" "default" {
  workspace_name = "terraform-example-workspace-${random_integer.default.result}"
  cu             = 10
  payment_type   = "PayAsYouGo"
  oss_bucket     = "oss://${alicloud_oss_bucket.default.bucket}/"
  ram_role_name  = alicloud_ram_role.default.role_name
  tags = {
    Created = "TF"
    For     = "example"
  }
}