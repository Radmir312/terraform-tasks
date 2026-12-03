terraform {
  required_providers {
    github = {
      source  = "integrations/github"
      version = "~> 6.0"
    }
  }
}

provider "github" {}

resource "github_repository" "demo" {
  name        = "terraform-github-demo"
  description = "Репозиторий, созданный через Terraform"
  visibility  = "public"
  auto_init   = true
}

resource "github_branch" "develop" {
  repository    = github_repository.demo.name
  branch        = "develop"
  source_branch = "main"
}

resource "github_repository_file" "gitignore" {
  repository     = github_repository.demo.name
  branch         = github_branch.develop.branch
  file           = ".gitignore"
  content        = "*.tfstate\n.terraform/\n"
  commit_message = "Add .gitignore via Terraform"
}

resource "github_branch_protection" "main" {
  repository_id    = github_repository.demo.node_id
  pattern          = "main"
  allows_deletions = false
}