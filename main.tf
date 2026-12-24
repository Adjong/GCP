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