resource "alicloud_cms_contact_group" "default" {
  name = "terraform-example"

  # Optional: the IDs of the contacts that belong to the group, e.g.
  # contacts = ["<contact_id>"]
}