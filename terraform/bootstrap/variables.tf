variable "project_name" {
  description = "Project name used for resource naming and tagging"
  type        = string
}

variable "aws_region" {
  description = "AWS region for bootstrap resources"
  type        = string
  default     = "us-east-1"
}

variable "state_bucket_name" {
  description = "Globally unique S3 bucket name for storing Terraform remote state"
  type        = string
}

variable "github_repo" {
  description = "GitHub repository in the format 'owner/repo-name'"
  type        = string
}

variable "github_branch" {
  description = "Git branch allowed to assume the GitHub Actions IAM role"
  type        = string
  default     = "main"
}
