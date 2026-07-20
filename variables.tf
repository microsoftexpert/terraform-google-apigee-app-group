# variables.tf — terraform-google-apigee-app-group
#
# Standalone module: `google_apigee_app_group.this`. An org-scoped, modern developer-app grouping
# construct — independent of the older `terraform-google-apigee-developer`/`terraform-google-apigee-developer-app`
# family, used for grouping consumer apps by channel/storefront rather than by individual developer.
#
# CONFIRMED via a live executable doc example: `org_id` is populated from
# `google_apigee_organization.apigee_org.id` — consumes the organization's `.id` output. This
# resource's own `org_id` description explicitly states the `organizations/{{org_name}}` format.
#
# CONFIRMED via the same live example: `name` and `display_name` are distinct fields — `name` is
# the identifier (`"my-app-group"`), `display_name` is the UI label (`"Test app group"`).
#
# NO `labels` VARIABLE — this resource has its own distinct `attributes` nested block instead
# (a list of arbitrary name/value pairs), confirmed via the same live example
# ("Apigee App Group With Attributes").

variable "org_id" {
 description = <<-EOT
 Apigee organization this app group belongs to, in the format `organizations/{{org_name}}`
 (`google_apigee_app_group.this.org_id`). Required.

 CONFIRMED via a live doc example to consume the organization's `.id` output. Sourceable from
 `terraform-google-apigee-organization`'s own `id` output.
 EOT
 type = string

 validation {
 condition = can(regex("^organizations/[^/]+$", var.org_id))
 error_message = "org_id: must be in the format organizations/{org_name}."
 }
}

variable "name" {
 description = <<-EOT
 Name of the AppGroup (`google_apigee_app_group.this.name`). Required. Characters restricted
 to `A-Z0-9._-$ %` per the provider schema. This is a force-new field.
 EOT
 type = string

 validation {
 condition = can(regex("^[A-Za-z0-9._$ %-]+$", var.name))
 error_message = "name: characters are restricted to A-Z0-9._-$ % (letters, digits, period, underscore, hyphen, dollar sign, space, percent)."
 }
}

variable "display_name" {
 description = <<-EOT
 App group name displayed in the UI (`google_apigee_app_group.this.display_name`). Optional,
 default `null`.
 EOT
 type = string
 default = null
}

variable "channel_id" {
 description = <<-EOT
 Channel identifier for the owner maintaining this grouping
 (`google_apigee_app_group.this.channel_id`). Optional, default `null`.
 EOT
 type = string
 default = null
}

variable "channel_uri" {
 description = <<-EOT
 Reference to the associated storefront/marketplace
 (`google_apigee_app_group.this.channel_uri`). Optional, default `null`.
 EOT
 type = string
 default = null
}

variable "status" {
 description = <<-EOT
 Status of the app group (`google_apigee_app_group.this.status`). Optional, default `null`
 (the provider's own default applies). One of `"active"` or `"inactive"` when set.

 Note per the provider schema: status changes are conventionally made via an
 UpdateAppGroupRequest action rather than a plain field update — this module still exposes it
 as a plain argument since that is what the Terraform resource schema itself accepts.
 EOT
 type = string
 default = null

 validation {
 condition = var.status == null || contains(["active", "inactive"], var.status)
 error_message = "status: must be one of \"active\" or \"inactive\" when set."
 }
}

variable "attributes" {
 description = <<-EOT
 List of arbitrary name/value attribute pairs (`google_apigee_app_group.this.attributes`).
 Optional, default `[]`. CONFIRMED via a live doc example — e.g.
 `{ name = "business_unit", value = "HR" }`.
 EOT
 type = list(object({
 name = optional(string)
 value = optional(string)
 }))
 default = []
}

variable "deletion_policy" {
 description = <<-EOT
 Whether Terraform is prevented from destroying this app group
 (`google_apigee_app_group.this.deletion_policy`). One of `"DELETE"`, `"ABANDON"`, or
 `"PREVENT"`.

 Defaults to `"PREVENT"` — a house extension over the provider's own native `"DELETE"` default.
 EOT
 type = string
 default = "PREVENT"

 validation {
 condition = contains(["DELETE", "ABANDON", "PREVENT"], var.deletion_policy)
 error_message = "deletion_policy: must be one of \"DELETE\", \"ABANDON\", or \"PREVENT\"."
 }
}

variable "timeouts" {
 description = <<-EOT
 Optional create/update/delete timeouts for `google_apigee_app_group.this`.
 EOT
 type = object({
 create = optional(string)
 update = optional(string)
 delete = optional(string)
 })
 default = null
}
