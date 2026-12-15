terraform {
  required_version = ">= 1.5"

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

# Une instance du module nginx par entrée de la map : clé = nom, valeur = port.
module "web" {
  source   = "./modules/nginx"
  for_each = var.conteneurs

  nom     = each.key
  port    = each.value.port
  memoire = each.value.memoire
  image   = docker_image.nginx.image_id
}

moved {
  from = docker_container.web["nginx-web"]
  to   = module.web["nginx-web"].docker_container.this
}

moved {
  from = docker_container.web["nginx-web2"]
  to   = module.web["nginx-web2"].docker_container.this
}

moved {
  from = docker_container.web["nginx-web3"]
  to   = module.web["nginx-web3"].docker_container.this
}
