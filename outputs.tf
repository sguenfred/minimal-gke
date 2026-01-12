output "meritis_gke_admin_sa_email" {
  value       = google_service_account.gke_admin.email
  description = "Email du service account GKE admin"
  # yes it is sensitive but we want it for the demo
  sensitive   = false
}

output "meritis_gke_admin_sa_key_json" {
  description = "⚠️ DEMO ONLY – Clé JSON du service account"
  value       = base64decode(google_service_account_key.gke_admin_key.private_key)
  # yes it is sensitive but we want it for the demo
  sensitive   = false
}
