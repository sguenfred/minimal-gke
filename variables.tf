variable "project_id" {
  description = "ID du projet GCP"
  type        = string
}

variable "region" {
  description = "Région GCP pour GKE"
  type        = string
  # europe-west9 est pas une mauvaise option mais il y as + de machine low cost comme on veut aux states
  # default     = "europe-west9"
  default = "us-central1"
}

variable "cluster_name" {
  description = "Nom du cluster GKE"
  type        = string
  default     = "demo-gke-gitlab"
}

variable "network" {
  description = "Nom du VPC à utiliser"
  type        = string
  default     = "default"
}

variable "subnetwork" {
  description = "Nom du Subnet à utiliser"
  type        = string
  default     = "default"
}

variable "min_node_count" {
  description = "Nombre minimal de nœuds dans le node pool"
  type        = number
  default     = 1
}

variable "max_node_count" {
  description = "Nombre maximal de nœuds dans le node pool"
  type        = number
  default     = 2
}

variable "machine_type" {
  description = "Type de machine pour les nœuds"
  type        = string
  default     = "e2-standard"
}

variable "machine_disk_type" {
  description = "Type de disque des nodes gke"
  type        = string
  default     = "pd-standard"
}

variable "machine_disk_size" {
  description = "Taille du disque des nodes gke"
  type        = number
  default     = 50
}
