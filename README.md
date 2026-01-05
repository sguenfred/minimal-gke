# minimal-gke

# idea
the main idea is to create a gke server that can be used to demo some workload and be accesed easily from internet.

It s desingned to run on a free google account (300$ of credits)
the ci-cd to deploy it is github (tested on the personal frederic benoit account)
We use terraform th create the infra and we specifically takes ideas from https://github.com/Neutrollized/free-tier-gke/blob/master/README.md

# Notes
here are the steps used to create this

* activate fbenoit personal github account
* activate fbenoit personal gcloud account
* activate kubernettes API from https://console.cloud.google.com/apis/library/container.googleapis.com?project=sunny-sandbox-480614-m9

## on gcp
gcp specific steps
* create a SA with the following rights
  * roles/container.admin
  * roles/compute.networkAdmin
  * roles/iam.serviceAccountUser
  * roles/storage.admin ou roles/storage.objectAdmin
* create a key for this SA and get save this json file to add it as GCP_SERVICE_ACCOUNT_KEY later
* create the tfstate-gke-demo GCS bucket to store tf file

## on gitlab
* on github create a project (or clone this one) with
* fill the following vars
  * GCP_SERVICE_ACCOUNT_KEY (masked + protected) json SA key
  * GCP_PROJECT_ID ID self explanatory
  * GCP_REGION ex : europe-west1
  * GKE_CLUSTER_NAME  ex : demo-gke-gitlab
  * TF_STATE_BUCKET  ex : tfstate-gke-demo (bucket previously created)
  * TF_STATE_PREFIX  ex : gke-demo/terraform
