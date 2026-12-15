terraform {
  required_version = ">= 1.5"

  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

resource "docker_container" "this" {
  name    = var.nom
  image   = var.image
  memory  = var.memoire * 1024 * 1024
  restart = "unless-stopped"

  ports {
    internal = 80
    external = var.port
    protocol = "tcp"
  }
}
