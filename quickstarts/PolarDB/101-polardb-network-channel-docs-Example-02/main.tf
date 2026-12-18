variable "source_db_cluster_id" {
  type        = string
  description = "ID of the existing source PolarDB cluster."
}

variable "target_ip" {
  type        = string
  description = "IP address of the target database inside the VPC."
}

variable "target_vpc_id" {
  type        = string
  description = "ID of the VPC the target endpoint resides in."
}

resource "alicloud_polardb_network_channel" "default" {
  db_cluster_id = var.source_db_cluster_id
  channel_name  = "replication_to_external"
  target_ip     = var.target_ip
  target_port   = "5432"
  vpc_id        = var.target_vpc_id
  notes         = "logical replication subscription target"
}