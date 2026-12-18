provider "alicloud" {
  region = "cn-beijing"
}

resource "alicloud_bailian_workspace" "default" {
  workspace_name = "terraform-example-all"
}

resource "alicloud_bailian_model_permission" "all" {
  workspace_id        = alicloud_bailian_workspace.default.id
  access_all_entities = "OPEN"
  models = [
    {
      model     = "qwen-plus"
      inference = true
      fine_tune = false
      deploy    = false
    }
  ]
}