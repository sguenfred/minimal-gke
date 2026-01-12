resource "google_container_cluster" "primary" {
  name     = var.cluster_name
  location = var.region

  network    = var.network
  subnetwork = var.subnetwork

  # On supprime le node pool par défaut pour gérer le nôtre
  remove_default_node_pool = true
  initial_node_count       = 1

  # Canal de release
  release_channel {
    channel = "REGULAR"
  }

  # Logs & monitoring de base
  logging_service    = "logging.googleapis.com/kubernetes"
  monitoring_service = "monitoring.googleapis.com/kubernetes"

  # API server authorized networks, etc. (simplifié pour la démo)
}

resource "google_container_node_pool" "primary_nodes" {
  name     = "${var.cluster_name}-pool"
  location = var.region
  cluster  = google_container_cluster.primary.name
  #no need to demo and conflict with for destroy task
  deletion_protection = false

  node_count = var.min_node_count

  autoscaling {
    min_node_count = var.min_node_count
    max_node_count = var.max_node_count
  }

  node_config {
    machine_type = var.machine_type
    disk_type    = var.machine_disk_type
    disk_size_gb = var.machine_disk_size

    # Scopes larges pour la démo (à affiner en prod)
    oauth_scopes = [
      "https://www.googleapis.com/auth/cloud-platform",
    ]

    # Labels pour montrer dans la démo qu'on peut tagger les nœuds
    labels = {
      env   = "demo"
      owner = "gitlab-ci"
    }

    metadata = {
      disable-legacy-endpoints = "true"
    }
  }

  management {
    auto_repair  = true
    auto_upgrade = true
  }
}
