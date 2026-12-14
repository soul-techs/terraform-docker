variable "conteneurs" {
  description = "Nom du conteneur et port externe"
  type        = map(number)
  default = {
    "nginx-web"  = 8087
    "nginx-web2" = 8088
    "nginx-web3" = 8089
  }

  validation {
    condition     = alltrue([for port in values(var.conteneurs) : port >= 1 && port <= 65535])
    error_message = "Chaque port doit être compris entre 1 et 65535."
  }

  validation {
    condition = alltrue([
      for nom in keys(var.conteneurs) :
      can(regex("^[a-zA-Z0-9][a-zA-Z0-9_.-]*$", nom))
    ])
    error_message = "Chaque nom de conteneur doit être un nom Docker valide (lettres, chiffres, _, . et -)."
  }
}
