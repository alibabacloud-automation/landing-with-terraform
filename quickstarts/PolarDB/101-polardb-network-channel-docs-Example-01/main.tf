variable "source_db_cluster_id" {
  type        = string
  description = "ID of the existing source PolarDB cluster."
}

variable "target_db_cluster_id" {
  type        = string
  description = "ID of the existing target PolarDB cluster."
}

resource "alicloud_polardb_network_channel" "default" {
  db_cluster_id        = var.source_db_cluster_id
  channel_name         = "replication_to_target"
  target_db_cluster_id = var.target_db_cluster_id
}