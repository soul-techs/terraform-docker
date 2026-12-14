variable "conteneurs" {
  description = "Nom du conteneur et port externe"
  type        = map(number)
  default = {
    "nginx-web"  = 8087
    "nginx-web2" = 8088
    "nginx-web3" = 8089
  }
}
