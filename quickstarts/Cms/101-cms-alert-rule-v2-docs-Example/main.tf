variable "name" {
  default = "tf-cms-alert-v2-r"
}

provider "alicloud" {
  region = "cn-shanghai"
  endpoints {
    cms = "metrics.cn-shanghai.aliyuncs.com"
  }
}

resource "alicloud_log_project" "default" {
  project_name = "${var.name}-sls"
}

resource "alicloud_cms_workspace" "default" {
  workspace_name = var.name
  sls_project    = alicloud_log_project.default.project_name
}

resource "alicloud_cms_alert_rule_v2" "default" {
  content_template = "umodel example alert on $${metric}"
  schedule_config {
    type          = "FIXED"
    interval_secs = "60"
  }
  datasource_config {
    type = "UMODEL"
  }
  action_integration_config {
    enabled = false
  }
  arms_integration_config {
    enabled = false
  }
  query_config {
    entity_type   = "apm.service"
    type          = "UMODEL_METRICSET_QUERY"
    entity_domain = "apm"
    metric        = "request_count"
    window_secs   = 60
    aggregate     = "AVG"
    label_filters {
      operator = "="
      value    = "web-server"
      name     = "app"
    }
    label_filters {
      operator = "="
      value    = "production"
      name     = "env"
    }
    metric_set = "apm.metric.apm.service"
  }
  display_name = var.name
  enabled      = true
  workspace    = alicloud_cms_workspace.default.id
  condition_config {
    operator      = "GT"
    type          = "UMODEL_METRICSET_CONDITION"
    severity      = "CRITICAL"
    duration_secs = "60"
    threshold     = 90
  }
  observe_resource_config {
    relation_type = "ALL"
    resources     = []
  }
  rca_config {
    enable_rca            = false
    digital_employee_name = "employee-a"
  }
}