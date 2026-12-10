variable "project_name" {
  description = "Project identifier used for naming and tagging resources"
  type        = string
}

variable "aws_region" {
  description = "AWS region where application resources are deployed"
  type        = string
  default     = "us-east-1"
}

variable "environment" {
  description = "Deployment environment name (e.g., dev, staging, prod)"
  type        = string
  default     = "dev"
}

variable "vpc_cidr" {
  description = "CIDR block for the application VPC"
  type        = string
  default     = "10.10.0.0/16"
}

variable "app_port" {
  description = "Port on which the Python application listens inside the container"
  type        = number
  default     = 8000
}

variable "image_tag" {
  description = "Container image tag to deploy from ECR"
  type        = string
  default     = "latest"
}

variable "task_cpu" {
  description = "CPU units for the Fargate task (e.g., 256, 512)"
  type        = number
  default     = 256
}

variable "task_memory" {
  description = "Memory in MiB for the Fargate task (e.g., 512, 1024)"
  type        = number
  default     = 512
}

variable "desired_count" {
  description = "Desired number of running ECS tasks"
  type        = number
  default     = 2
}
