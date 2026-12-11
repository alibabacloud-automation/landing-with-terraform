variable "name" {
  default = "terraform-example"
}

data "alicloud_db_zones" "default" {
  engine                   = "SQLServer"
  engine_version           = "2017_std_ha"
  instance_charge_type     = "PostPaid"
  category                 = "HighAvailability"
  db_instance_storage_type = "cloud_essd"
}

data "alicloud_db_instance_classes" "default" {
  zone_id                  = data.alicloud_db_zones.default.zones.0.id
  engine                   = "SQLServer"
  engine_version           = "2017_std_ha"
  category                 = "HighAvailability"
  db_instance_storage_type = "cloud_essd"
  instance_charge_type     = "PostPaid"
  db_instance_class        = "mssql.x4.medium.s2"
}

data "alicloud_vpcs" "default" {
  is_default = true
}

resource "alicloud_vswitch" "default" {
  vpc_id       = data.alicloud_vpcs.default.ids.0
  cidr_block   = cidrsubnet(data.alicloud_vpcs.default.vpcs[0].cidr_block, 8, 8)
  zone_id      = data.alicloud_db_zones.default.ids.0
  vswitch_name = var.name
}

resource "alicloud_db_instance" "default" {
  engine                   = "SQLServer"
  engine_version           = "2017_std_ha"
  db_instance_storage_type = "cloud_essd"
  instance_type            = "mssql.x4.medium.s2"
  instance_storage         = data.alicloud_db_instance_classes.default.instance_classes.0.storage_range.0.min
  vswitch_id               = alicloud_vswitch.default.id
  instance_name            = var.name
}

resource "alicloud_rds_db_instance_security_group_rule" "default" {
  instance_id    = alicloud_db_instance.default.id
  port_range     = "2383/2383"
  ip_protocol    = "TCP"
  source_cidr_ip = "0.0.0.0/0"
  description    = "SQL Server Analysis Services"
}