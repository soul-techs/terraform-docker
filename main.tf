terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"


    }

  }
}

provider "docker" {

  host = "npipe:////./pipe/dockerDesktopLinuxEngine"
}


resource "docker_image" "nginx" {
  name         = "nginx:1.29"
  keep_locally = true

}


resource "docker_container" "web" {
  for_each = var.conteneurs
  name     = each.key
  image    = docker_image.nginx.image_id

  ports {
    internal = 80
    external = each.value
  }

}

moved {
  from = docker_container.web
  to   = docker_container.web["nginx-web"]
}
moved {
  from = docker_container.web2
  to   = docker_container.web["nginx-web2"]
}

