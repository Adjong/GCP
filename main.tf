terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 7.0"
    }
  }
}

# Which GCP project and region to work in
provider "google" {
  project = "gcp-nonfs-csgtm"
  region  = "us-central1"
}

# Read only: ask GCP which zones exist in this region
data "google_compute_zones" "test" {}

# Show the answer
output "zones" {
  value = data.google_compute_zones.test.names
}