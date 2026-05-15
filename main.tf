terraform {
  required_providers {
    minikube = {
      source  = "scott-the-programmer/minikube"
      version = "0.6.0"
    }
  }
}

provider "minikube" {}

resource "minikube_cluster" "minikube_docker"{
    driver = "docker"
    cluster_name = "complete-devops-project"
    cpus = 2
    memory = 2800
    addons = [
        "default-storageclass",
        "storage-provisioner",
    ]
}