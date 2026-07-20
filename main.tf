# main.tf — terraform-google-apigee-app-group
#
# Standalone module: `google_apigee_app_group.this`. `org_id` consumes the organization's own
# `.id` output — CONFIRMED via a live doc example.

resource "google_apigee_app_group" "this" {
 org_id = var.org_id
 name = var.name
 display_name = var.display_name
 channel_id = var.channel_id
 channel_uri = var.channel_uri
 status = var.status

 dynamic "attributes" {
 for_each = var.attributes
 content {
 name = attributes.value.name
 value = attributes.value.value
 }
 }

 deletion_policy = var.deletion_policy

 dynamic "timeouts" {
 for_each = var.timeouts != null ? [var.timeouts]: []
 content {
 create = try(timeouts.value.create, null)
 update = try(timeouts.value.update, null)
 delete = try(timeouts.value.delete, null)
 }
 }
}
