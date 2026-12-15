output "url" {
  description = "URL d'accès au conteneur nginx depuis la machine locale"
  value       = "http://localhost:${var.port}"
}

output "nom" {
  description = "Nom du conteneur créé"
  value       = docker_container.this.name
}

output "id" {
  description = "Identifiant du conteneur créé"
  value       = docker_container.this.id
}

output "memoire" {
  description = "Memoire du conteneur"
  value       = docker_container.this.memory

}
