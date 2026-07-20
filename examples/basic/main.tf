terraform {
 required_version = ">= 1.12.0"
 required_providers {
 google = {
 source = "hashicorp/google"
 version = "~> 7.0"
 }
 }
}

provider "google" {}

module "apigee_org" {
 source = "git::https://github.com/microsoftexpert/terraform-google-apigee-organization.git?ref=v1.0.0"

 project_id = "casey-prod-apigee"
 analytics_region = "us-central1"
 disable_vpc_peering = true
}

module "apigee_app_group" {
 source = "git::https://github.com/microsoftexpert/terraform-google-apigee-app-group.git?ref=v1.0.0"

 org_id = module.apigee_org.id
 name = "my-app-group"
 display_name = "Test app group"
 channel_id = "storefront"
 channel_uri = "https://my-dev-portal.org/groups/my-group"
 status = "active"

 attributes = [
 { name = "business_unit", value = "HR" },
 { name = "department", value = "payroll" },
 ]
}

output "app_group_id" {
 value = module.apigee_app_group.id
}
