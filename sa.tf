resource "google_service_account" "gke_admin" {
  account_id   = "meritis-gke-admin"
  display_name = "Meritis GKE Admin (demo only)"
  project      = var.project_id
}

# Permissions GKE admin
resource "google_project_iam_member" "gke_admin_container" {
  project = var.project_id
  role    = "roles/container.admin"
  member  = "serviceAccount:${google_service_account.gke_admin.email}"
}

# Lecture projet (souvent nécessaire avec gcloud)
resource "google_project_iam_member" "gke_admin_viewer" {
  project = var.project_id
  role    = "roles/viewer"
  member  = "serviceAccount:${google_service_account.gke_admin.email}"
}

# Accès aux images (selon ton registry)
resource "google_project_iam_member" "gke_admin_artifact" {
  project = var.project_id
  role    = "roles/artifactregistry.reader"
  member  = "serviceAccount:${google_service_account.gke_admin.email}"
}

resource "google_project_iam_member" "gke_admin_cluster_viewer" {
  project = var.project_id
  role    = "roles/container.clusterViewer"
  member  = "serviceAccount:${google_service_account.gke_admin.email}"
}

# Création de la clé
resource "google_service_account_key" "gke_admin_key" {
  service_account_id = google_service_account.gke_admin.name
  public_key_type    = "TYPE_X509_PEM_FILE"
}
