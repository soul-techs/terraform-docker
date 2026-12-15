variable "conteneurs" {
  description = "Nom du conteneur, port externe et mémoire en Mo"
  type = map(object({
    port    = number
    memoire = number
  }))
  default = {
    "nginx-web"  = { port = 8087, memoire = 128 }
    "nginx-web2" = { port = 8088, memoire = 256 }
    "nginx-web3" = { port = 8089, memoire = 128 }
  }

  validation {
    condition     = alltrue([for c in values(var.conteneurs) : c.port >= 1 && c.port <= 65535])
    error_message = "Chaque port doit être compris entre 1 et 65535."
  }

  validation {
    condition     = alltrue([for c in values(var.conteneurs) : c.memoire >= 6])
    error_message = "Chaque limite de mémoire doit être d'au moins 6 Mo."
  }

  validation {
    condition = alltrue([
      for nom in keys(var.conteneurs) :
      can(regex("^[a-zA-Z0-9][a-zA-Z0-9_.-]*$", nom))
    ])
    error_message = "Chaque nom de conteneur doit être un nom Docker valide (lettres, chiffres, _, . et -)."
  }
}
