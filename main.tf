resource "github_repository" "example" {
  name        = "django-project-tf"
  description = "Deployed a microservices web application using Terraform"
  visibility  = "public"
}

provider "github" {
  token = var.github_token
  owner = "Radus1k"
}