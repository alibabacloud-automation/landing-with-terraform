provider "alicloud" {
  region = "cn-beijing"
}

resource "alicloud_bailian_workspace" "default" {
  workspace_name = "terraform-example-closed"
}

resource "alicloud_bailian_model_permission" "closed" {
  workspace_id        = alicloud_bailian_workspace.default.id
  access_all_entities = "CLOSE"
  models = [
    {
      model     = "qwen-plus"
      inference = true
      fine_tune = false
      deploy    = false
    }
  ]
}