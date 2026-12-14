# terraform-docker

Projet d'apprentissage de Terraform : cretaion de conteneurs Nginx avec le provider

## Prérequis
- Docker Desktop lancé
- Terraform
## Utilisation
```bash
terraform init      # télécharge le provider
terraform plan      # montre ce qui va changer
terraform apply     # crée les conteneurs
terraform output    # affiche les adresses
terraform destroy   # supprime tout
```

## Ajouter un conteneur
Ajouter une ligne dans la variable `conteneurs` de `variables.tf` :
`"nginx-web4" = 8090`

## Ce que j'ai appris
- creation d'un conteneur
- creation des variables et sortie
- creation de plusieurs conteneurs en un 

- moved remplacer un coneteneur sans conflit
- for_each le genie qui permet ... plusieurs conetneur du meme image sur differente port

- plan nous donne des infos sur les changement apporté

- apply pour appliquer les changement