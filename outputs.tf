output "urls" {
  description = "URLs d'accès aux conteneurs, dans l'ordre des clés de var.conteneurs"
  value       = [for m in module.web : m.url]
}
