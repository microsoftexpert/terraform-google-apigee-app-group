# ☁️ Google Cloud **Apigee App Group** Terraform Module

> Manages an org-scoped, modern developer-app grouping construct for Apigee. Targets
> `hashicorp/google ~> 7.0`.

![Terraform](https://img.shields.io/badge/Terraform-%3E%3D1.12.0-7B42BC?logo=terraform)
![Provider](https://img.shields.io/badge/google-~%3E7.0-4285F4?logo=googlecloud)
![Module Version](https://img.shields.io/badge/module-v1.0.0-1F6FEB)
![Module Type](https://img.shields.io/badge/type-standalone-8957E5)
![Resource Count](https://img.shields.io/badge/resources-1-2E7D32)
![Posture](https://img.shields.io/badge/posture-plan--only-174EA6)

---

## 🧩 Overview

- Provisions a single `google_apigee_app_group` — a modern developer-app grouping construct,
 independent of the older Developer/Developer App resources, organized by channel/storefront.
- `name` (the identifier) and `display_name` (the UI label) are distinct, confirmed fields.
- `attributes` is a repeating name/value block serving as this resource's labels-equivalent —
 there is no separate `labels` argument.

> 💡 **Why it matters:** app groups let API consumers be organized by distribution channel
> (a partner storefront, an internal marketplace) rather than by individual developer identity,
> matching how many organizations actually manage third-party API access today.

---

## ❤️ Support this project

If these Terraform modules have been helpful to you or your organization, I'd appreciate your support in any of the following ways:

- ⭐ **Star this repository** to help others discover this Terraform module.
- 🤝 **Connect with me on LinkedIn:** [linkedin.com/in/microsoftexpert](https://www.linkedin.com/in/microsoftexpert)
- ☕ **Buy me a coffee:** [buymeacoffee.com/microsoftexpert](https://buymeacoffee.com/microsoftexpert)

Whether it's a star, a professional connection, or a coffee, every gesture helps keep these modules actively maintained and continually improving. Thank you for being part of the community!

---

## 🗺️ Where this fits

```mermaid
flowchart LR
 ORG["terraform-google-apigee-organization<br/>(required)"]:::keystone
 THIS["terraform-google-apigee-app-group<br/>(this module — standalone)"]:::thismodule

 ORG -.->|"id -> org_id"| THIS

 classDef thismodule fill:#4285F4,color:#FFFFFF,stroke:#174EA6,stroke-width:1px;
 classDef keystone fill:#174EA6,color:#FFFFFF,stroke:#174EA6,stroke-width:1px;
```

---

## 🧬 What this builds

```mermaid
flowchart TB
 subgraph Inputs
 ORGID["var.org_id"]
 NAME["var.name"]
 DNAME["var.display_name"]
 CHID["var.channel_id"]
 CHURI["var.channel_uri"]
 STATUS["var.status"]
 ATTRS["var.attributes"]
 end

 KEYSTONE["google_apigee_app_group.this"]:::keystone

 ORGID --> KEYSTONE
 NAME --> KEYSTONE
 DNAME --> KEYSTONE
 CHID --> KEYSTONE
 CHURI --> KEYSTONE
 STATUS --> KEYSTONE
 ATTRS -->|"dynamic block"| KEYSTONE

 KEYSTONE --> OUTID["id, app_group_id, organization, created_at, last_modified_at"]

 classDef keystone fill:#174EA6,color:#FFFFFF,stroke:#174EA6,stroke-width:1px;
```

**Resource inventory**: one resource, `google_apigee_app_group.this`.

---

## ✅ Provider / Versions

| Item | Value |
|---|---|
| Terraform | `>= 1.12.0` |
| `google` provider | `~> 7.0` |
| Provider block | None — the caller configures `google` |

**Schema notes that bite**:

- `org_id` is CONFIRMED via a live doc example to consume the organization's `.id` output.
- `name` (identifier, restricted to `A-Z0-9._-$ %`) and `display_name` (free-form UI label) are
 distinct fields, CONFIRMED via the same example.
- `status` changes are conventionally made via an UpdateAppGroupRequest action per the provider's
 own schema description, though this module exposes it as a plain argument since that is what
 the Terraform resource schema accepts.
- No `labels` — this resource has its own distinct `attributes` nested block instead.

---

## 🔑 Required IAM Roles

- `roles/apigee.admin` or a narrower app-group-administration role.

---

## ☁️ GCP Prerequisites

- `apigee.googleapis.com` enabled.
- An Apigee organization must already exist.
- Per the confirmed live doc example, at least one Apigee instance should exist first (an
 operational ordering recommendation, not a data dependency the schema enforces directly).

---

## 📁 Module Structure

```
terraform-google-apigee-app-group/
├── providers.tf # required_providers + required_version
├── variables.tf # org_id, name, display_name, channel_id, channel_uri, status, attributes, deletion_policy, timeouts
├── main.tf # google_apigee_app_group.this
├── outputs.tf # id, app_group_id, organization, created_at, last_modified_at
├── README.md
├── SCOPE.md
└── examples/
 └── basic/
```

---

## ⚙️ Quick Start

```hcl
module "apigee_app_group" {
  source = "git::https://github.com/microsoftexpert/terraform-google-apigee-app-group.git?ref=v1.0.0"

  org_id       = module.apigee_org.id
  name         = "partner-storefront-group"
  display_name = "Partner Storefront Group"
  channel_id   = "storefront"
  channel_uri  = "https://partner-portal.casey.example.com/groups/partner-storefront-group"
  status       = "active"
}
```

> ℹ️ The caller configures the `google` provider block with valid ADC, Workload Identity
> Federation, or a service-account key per our authentication model.

---

## 🔌 Cross-Module Contract

**Consumes**

| Input | Type | Source module |
|---|---|---|
| `org_id` | `string` | `terraform-google-apigee-organization` (required, CONFIRMED `.id`) |

**Emits**

| Output | Description | Consumed by |
|---|---|---|
| `id` | Terraform-internal id | None in this batch |
| `app_group_id` | Internal identifier (cannot be edited) | None in this batch |
| `organization` | Computed organization name | None in this batch |
| `created_at` | Creation timestamp (ms since epoch) | None in this batch |
| `last_modified_at` | Last-updated timestamp (ms since epoch) | None in this batch |

No `self_link`.

---

## 📚 Example Library

<details>
<summary><strong>1 · Matches the upstream basic doc example</strong></summary>

```hcl
module "apigee_app_group" {
  source = "git::https://github.com/microsoftexpert/terraform-google-apigee-app-group.git?ref=v1.0.0"

  org_id       = module.apigee_org.id
  name         = "my-app-group"
  display_name = "Test app group"
  channel_id   = "storefront"
  channel_uri  = "https://my-dev-portal.org/groups/my-group"
  status       = "active"
}
```
</details>

<details>
<summary><strong>2 · With attributes (matches the upstream "With Attributes" doc example)</strong></summary>

```hcl
module "apigee_app_group_with_attributes" {
  source = "git::https://github.com/microsoftexpert/terraform-google-apigee-app-group.git?ref=v1.0.0"

  org_id       = module.apigee_org.id
  name         = "my-app-group"
  display_name = "Test app group"
  channel_id   = "storefront"
  channel_uri  = "https://my-dev-portal.org/groups/my-group"
  status       = "active"

  attributes = [
    { name = "business_unit", value = "HR" },
    { name = "department", value = "payroll" },
  ]
}
```
</details>

<details>
<summary><strong>3 · Minimal app group (name only)</strong></summary>

```hcl
module "apigee_app_group_minimal" {
  source = "git::https://github.com/microsoftexpert/terraform-google-apigee-app-group.git?ref=v1.0.0"

  org_id = module.apigee_org.id
  name   = "minimal-group"
}
```
</details>

<details>
<summary><strong>4 · Inactive app group (staged, not yet enabled)</strong></summary>

```hcl
module "apigee_app_group_staged" {
  source = "git::https://github.com/microsoftexpert/terraform-google-apigee-app-group.git?ref=v1.0.0"

  org_id       = module.apigee_org.id
  name         = "staged-group"
  display_name = "Staged Partner Group"
  status       = "inactive"
}
```
</details>

<details>
<summary><strong>5 · Partner storefront channel</strong></summary>

```hcl
module "apigee_app_group_partner" {
  source = "git::https://github.com/microsoftexpert/terraform-google-apigee-app-group.git?ref=v1.0.0"

  org_id       = module.apigee_org.id
  name         = "partner-storefront-group"
  display_name = "Partner Storefront Group"
  channel_id   = "storefront"
  channel_uri  = "https://partner-portal.casey.example.com/groups/partner-storefront-group"
  status       = "active"
}
```
</details>

<details>
<summary><strong>6 · Business-unit-tagged app group</strong></summary>

```hcl
module "apigee_app_group_finance" {
  source = "git::https://github.com/microsoftexpert/terraform-google-apigee-app-group.git?ref=v1.0.0"

  org_id       = module.apigee_org.id
  name         = "finance-consumers"
  display_name = "Finance Consumers"
  status       = "active"

  attributes = [
    { name = "business_unit", value = "Finance" },
  ]
}
```
</details>

<details>
<summary><strong>7 · Multiple app groups for different channels</strong></summary>

```hcl
module "apigee_app_group_internal" {
  source = "git::https://github.com/microsoftexpert/terraform-google-apigee-app-group.git?ref=v1.0.0"

  org_id       = module.apigee_org.id
  name         = "internal-consumers"
  display_name = "Internal Consumers"
  channel_id   = "internal"
  status       = "active"
}

module "apigee_app_group_external" {
  source = "git::https://github.com/microsoftexpert/terraform-google-apigee-app-group.git?ref=v1.0.0"

  org_id       = module.apigee_org.id
  name         = "external-consumers"
  display_name = "External Consumers"
  channel_id   = "external"
  status       = "active"
}
```
> ℹ️ Each app group is its own singleton — one module instance per `name`, never a `for_each`
> inside a single instance.
</details>

<details>
<summary><strong>8 · Custom deletion_policy (ABANDON for a throwaway test group)</strong></summary>

```hcl
module "apigee_app_group_scratch" {
  source = "git::https://github.com/microsoftexpert/terraform-google-apigee-app-group.git?ref=v1.0.0"

  org_id          = module.apigee_org.id
  name            = "scratch-group"
  deletion_policy = "ABANDON"
}
```
</details>

<details>
<summary><strong>9 · Custom timeouts</strong></summary>

```hcl
module "apigee_app_group" {
  source = "git::https://github.com/microsoftexpert/terraform-google-apigee-app-group.git?ref=v1.0.0"

  org_id       = module.apigee_org.id
  name         = "my-app-group"
  display_name = "Test app group"

  timeouts = {
    create = "5m"
    update = "5m"
    delete = "5m"
  }
}
```
</details>

<details>
<summary><strong>10 · Reading computed metadata back</strong></summary>

```hcl
output "app_group_internal_id" {
  value = module.apigee_app_group.app_group_id
}

output "app_group_created_at" {
  value = module.apigee_app_group.created_at
}
```
</details>

<details>
<summary><strong>11 · 🏗️ End-to-end composition</strong></summary>

```hcl
module "apigee_org" {
  source = "git::https://github.com/microsoftexpert/terraform-google-apigee-organization.git?ref=v1.0.0"

  project_id          = "casey-prod-apigee"
  analytics_region    = "us-central1"
  disable_vpc_peering = true
}

module "apigee_app_group" {
  source = "git::https://github.com/microsoftexpert/terraform-google-apigee-app-group.git?ref=v1.0.0"

  org_id       = module.apigee_org.id
  name         = "my-app-group"
  display_name = "Test app group"
  channel_id   = "storefront"
  channel_uri  = "https://my-dev-portal.org/groups/my-group"
  status       = "active"

  attributes = [
    { name = "business_unit", value = "HR" },
    { name = "department", value = "payroll" },
  ]
}
```
</details>

---

## 📥 Inputs

| Group | Variables |
|---|---|
| Identity | `org_id`, `name`, `display_name` |
| Channel | `channel_id`, `channel_uri` |
| Configuration | `status`, `attributes` |
| Lifecycle | `deletion_policy`, `timeouts` |

<details>
<summary>Full <code>object</code> schemas</summary>

```hcl
variable "org_id" {
  type = string
}

variable "name" {
  type = string
}

variable "display_name" {
  type    = string
  default = null
}

variable "channel_id" {
  type    = string
  default = null
}

variable "channel_uri" {
  type    = string
  default = null
}

variable "status" {
  type    = string
  default = null
}

variable "attributes" {
  type = list(object({
    name  = optional(string)
    value = optional(string)
  }))
  default = []
}

variable "deletion_policy" {
  type    = string
  default = "PREVENT"
}

variable "timeouts" {
  type = object({
    create = optional(string)
    update = optional(string)
    delete = optional(string)
  })
  default = null
}
```
</details>

---

## 🧾 Outputs

| Output | Description |
|---|---|
| `id` | Terraform-internal id of the app group |
| `app_group_id` | Internal identifier (cannot be edited) |
| `organization` | Computed organization name |
| `created_at` | Creation timestamp (ms since epoch) |
| `last_modified_at` | Last-updated timestamp (ms since epoch) |

No `self_link` output.

---

## 🧠 Architecture Notes

- `org_id` is CONFIRMED `.id` via a live doc example.
- `name` and `display_name` are distinct — `name` is the restricted-character identifier,
 `display_name` is a free-form UI label.
- `attributes` serves this resource's labels-equivalent role — there is no separate `labels`
 argument.

---

## 🧱 Design Principles

| Concern | Secure default | Opt-out (explicit) |
|---|---|---|
| App group deletion | `deletion_policy = "PREVENT"` | Caller sets `"DELETE"` or `"ABANDON"` explicitly |

---

## 🚀 Runbook

```bash
terraform init -backend=false
terraform validate
terraform fmt -check
```

Pin `?ref=v1.0.0` — never a branch. This library is plan-only; a human applies from CI with valid
credentials.

---

## 🧪 Testing

`validate`/`fmt -check` confirm structural and syntactic correctness only, including `name`'s
restricted character set and `status`'s enum. They do NOT confirm the referenced organization
exists, nor that developer apps are actually assigned to this group correctly — those surface
only at `apply` time or in subsequent Apigee console/API interactions against a real project.

---

## 💬 Example Output

```
id = "organizations/casey-prod-apigee/appgroups/my-app-group"
app_group_id = "a1b2c3d4-e5f6-7890-abcd-ef1234567890"
organization = "casey-prod-apigee"
```

---

## 🔍 Troubleshooting

| Symptom | Cause | Fix |
|---|---|---|
| `plan` rejects `name` | Value contains characters outside `A-Z0-9._-$ %` | Restrict `name` to the allowed character set |
| `plan` rejects `status` | Value isn't `"active"` or `"inactive"` | Use exactly one of those two literals |
| Status change doesn't take effect as expected | Provider docs note status is conventionally updated via an UpdateAppGroupRequest action | Confirm the change actually applied via `terraform plan` after `apply`, and check the Apigee console if uncertain |

---

## 🔗 Related Docs

- [`google_apigee_app_group` resource docs](https://registry.terraform.io/providers/hashicorp/google/latest/docs/resources/apigee_app_group)
- `terraform-google-apigee-organization` — required parent module
- This module's [`SCOPE.md`](./SCOPE.md)
