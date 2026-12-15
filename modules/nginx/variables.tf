variable "nom" {
  description = "Nom du conteneur"
  type        = string

  validation {
    condition     = can(regex("^[a-zA-Z0-9][a-zA-Z0-9_.-]*$", var.nom))
    error_message = "Le nom du conteneur doit être un nom Docker valide (lettres, chiffres, _, . et -)."
  }
}

variable "port" {
  description = "Port externe"
  type        = number

  validation {
    condition     = var.port >= 1 && var.port <= 65535
    error_message = "Le port doit être compris entre 1 et 65535."
  }
}

variable "image" {
  description = "Identifiant de l'image Docker"
  type        = string

  validation {
    condition     = length(var.image) > 0
    error_message = "L'identifiant de l'image ne peut pas être vide."
  }
}

variable "memoire" {
  description = "Limite de mémoire du conteneur en méga-octets (Mo)"
  type        = number

  validation {
    condition     = var.memoire >= 6
    error_message = "La mémoire doit être d'au moins 6 Mo."
  }
}
