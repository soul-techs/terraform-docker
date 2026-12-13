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
  name  = "nginx-web"
  image = docker_image.nginx.image_id


  ports {

    internal = 80
    external = var.port_web
  }

}

resource "docker_container" "web2" {
  name  = "nginx-web2"
  image = docker_image.nginx.image_id

  ports {
    internal = 80
    external = var.port_web2

  }

}

