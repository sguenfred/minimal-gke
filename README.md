# minimal-gke

# idea
the main idea is to create a gke server that can be used to demo some workload and be accesed easily from internet.

It s desingned to run on a free google account (300$ of credits)
the ci-cd to deploy it is github (tested on the personal frederic benoit account)
We use terraform th create the infra and we specifically takes ideas from https://github.com/Neutrollized/free-tier-gke/blob/master/README.md

# what it does
Given some classic vars like region, project_id, sa_key, ... It use terraform to create a small gke cluster on google. terraform will output a newly create sa key that have needed right to administratethe gke cluster. You can use it later with commandd like `gcloud auth activate-service-account --key-file=git/minimal-gke/gcp-gke-sa-key.json` to connect to you newly gke cluster, but this is a story for another time

# Setup
here are the steps used to create this

* activate fbenoit personal github account
* activate fbenoit personal gcloud account
* activate kubernettes API from https://console.cloud.google.com/apis/library/container.googleapis.com?project=sunny-sandbox-480614-m9

* Find a Linux then
  * install gcloud command
  * install terraform command
  * install git command
  * install gitlabci-local
  * configure variables on gitlabci-loca

## on gcp
gcp specific steps
* create a master SA with the following rights use `gcloud projects get-iam-policy $PROJECT_ID   --flatten="bindings[].members"   --filter="bindings.members:serviceAccount:meritisdemo@sunny-sandbox-480614-m9.iam.gserviceaccount.com"   --format="table(bindings.role)` to verify sa rihghts
  * roles/compute.admin
  * roles/compute.networkAdmin
  * roles/container.admin
  * roles/container.clusterAdmin
  * roles/iam.serviceAccountAdmin
  * roles/iam.serviceAccountKeyAdmin
  * roles/iam.serviceAccountUser
  * roles/resourcemanager.projectIamAdmin
  * roles/storage.admin
* create a key for this SA and get save this json file to add it as GCP_SERVICE_ACCOUNT_KEY later `export GCP_SERVICE_ACCOUNT_KEY=$(cat gcp-sa-key.json | jq -Rs .)` may be helpfull
* create the tfstate-gke-demo GCS bucket to store tf file

## use case with gitlab
* on github create a project (or clone this one) with
* fill the following vars
  * GCP_SERVICE_ACCOUNT_KEY containing the json master SA key
  * GCP_PROJECT_ID ID self explanatory
  * GCP_REGION ex : europe-west1
  * GKE_CLUSTER_NAME  ex : demo-gke-gitlab
  * TF_STATE_BUCKET  ex : tfstate-gke-demo (bucket previously created)
  * TF_STATE_PREFIX  ex : gke-demo/terraform
* launch the pipeline on main branch. we create phase will end you should have a anrtifact with json file contaning creds for the neyly cerate gke cluster
