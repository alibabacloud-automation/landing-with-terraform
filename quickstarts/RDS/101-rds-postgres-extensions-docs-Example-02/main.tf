variable "db_instance_id" {
  type = string
}

variable "db_name" {
  type = string
}

variable "account_name" {
  type = string
}

resource "alicloud_rds_postgres_extensions" "example" {
  db_instance_id = var.db_instance_id
  db_name        = var.db_name
  extensions     = ["pgcrypto"]
  account_name   = var.account_name

  timeouts {
    create = "20m"
    read   = "5m"
    update = "20m"
    delete = "10m"
  }
}