output "urls" {
  value = [for port in values(var.conteneurs) : "http://localhost:${port}"]
}