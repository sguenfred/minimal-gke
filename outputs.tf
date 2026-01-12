output "meritis_gke_admin_sa_email" {
  # sensitive = false dont affect know sensitive value we must trick it
  # value       = google_service_account.gke_admin.email
  value = nonsensitive(google_service_account.gke_admin.email)
  description = "Email du service account GKE admin"
}

output "meritis_gke_admin_sa_key_json" {
  description = "⚠️ DEMO ONLY – Clé JSON du service account"
  value       = nonsensitive(base64decode(google_service_account_key.gke_admin_key.private_key))
}
