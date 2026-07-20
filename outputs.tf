# No `self_link` output: confirmed absent from this resource. `attributes` is this resource's own
# labels-equivalent — no separate labels output needed.

output "id" {
 description = "Terraform-internal id of the app group."
 value = google_apigee_app_group.this.id
}

output "app_group_id" {
 description = "Internal identifier that cannot be edited."
 value = google_apigee_app_group.this.app_group_id
}

output "organization" {
 description = "Computed organization name displayed in the UI."
 value = google_apigee_app_group.this.organization
}

output "created_at" {
 description = "Created time as milliseconds since epoch."
 value = google_apigee_app_group.this.created_at
}

output "last_modified_at" {
 description = "Modified time as milliseconds since epoch."
 value = google_apigee_app_group.this.last_modified_at
}
