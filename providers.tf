terraform {
  required_version = ">= 1.5.0"

  backend "gcs" {
    # Les valeurs (bucket, prefix, project) sont fournies par
    # `terraform init -backend-config=...` dans le pipeline GitLab.
  }

  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "~> 6.0"
    }
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
}
