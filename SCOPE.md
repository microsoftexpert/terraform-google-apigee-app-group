# SCOPE.md — terraform-google-apigee-app-group

## Design intent

A standalone module managing an org-scoped, modern developer-app grouping construct
(`google_apigee_app_group.this`) — independent of the older
`terraform-google-apigee-developer`/`terraform-google-apigee-developer-app` family, used for grouping consumer
apps by channel/storefront rather than by individual developer.

## In scope

- `google_apigee_app_group.this` (keystone, standalone per organization/app-group-name pair).
  `attributes` is modeled as a repeating nested block via `dynamic`, not a separate child
  resource.

## Out of scope / consumed by id

- `terraform-google-apigee-organization` — required, referenced via `org_id` using the parent's own
  `.id` output (CONFIRMED via a live doc example).
- `terraform-google-apigee-instance` — the confirmed live doc example shows a `depends_on` against a
  `google_apigee_instance` resource, though no direct argument reference exists between the two
  resources — noted as an operational ordering dependency, not a data dependency.

## Consumes

| Input | Type | Source module |
|---|---|---|
| `org_id` | `string` | `terraform-google-apigee-organization` (required, CONFIRMED `.id`) |

## 🔑 Required IAM Roles

- `roles/apigee.admin` or a narrower app-group-administration role.

## ☁️ GCP Prerequisites

- `apigee.googleapis.com` enabled.
- An Apigee organization must already exist.
- Per the confirmed live doc example's own `depends_on`, at least one Apigee instance should
  exist before creating an app group, though the resource schema shows no direct argument linking
  the two — treat this as an operational ordering recommendation.

## Emits

| Output | Description | Consumed by |
|---|---|---|
| `id` | Terraform-internal id | None in this batch |
| `app_group_id` | Internal identifier (cannot be edited) | None in this batch |
| `organization` | Computed organization name | None in this batch |
| `created_at` | Creation timestamp (ms since epoch) | None in this batch |
| `last_modified_at` | Last-updated timestamp (ms since epoch) | None in this batch |

No `self_link`.

## Provider gotchas

- **`org_id` -> `.id`, CONFIRMED via a live doc example** — the doc example populates
  `org_id = google_apigee_organization.apigee_org.id`.
- **`name` vs `display_name` are distinct fields**, CONFIRMED via the same example — `name` is
  the identifier (restricted character set `A-Z0-9._-$ %`), `display_name` is a separate free-form
  UI label.
- **`status` changes are conventionally made via an UpdateAppGroupRequest action**, per the
  provider's own schema description, rather than a plain field update — this module still exposes
  `status` as a plain argument since that is what the Terraform resource schema itself accepts.
- **No `labels`** — this resource has its own distinct `attributes` nested block (arbitrary
  name/value pairs) serving a similar purpose, confirmed via the live "With Attributes" doc
  example.
- **No `self_link`** — confirmed absent.

## Design decisions

- `attributes` modeled as `list(object(...))` rendered via `dynamic`, matching the provider's own
  repeating nested block structure — confirmed via a live example showing two independent
  `attributes {}` blocks.
