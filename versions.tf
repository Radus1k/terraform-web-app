terraform {
  required_providers {
    github = { source = "integrations/github", version = "~> 6.0" }
    aws    = { source = "hashicorp/aws",       version = "~> 5.0" }
  }
}

# provider "github" {
#   token = var.github_token
#   owner = "Radus1k"
# }

provider "aws" {
  region = var.aws_region
}

# provider "key_name" {
#   region = var.key_name
# }
