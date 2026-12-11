resource "alicloud_db_instance" "example" {
  # Keep the existing instance arguments.

  parameters {
    name  = "shared_preload_libraries"
    value = "'pg_stat_statements,auth_delay,auto_explain,pgaudit'"
  }
  force_restart = true
}