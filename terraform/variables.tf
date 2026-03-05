variable "aws_region" {
  description = "AWS region where the EKS cluster lives."
  type        = string
  default     = "us-east-1"
}

variable "cluster_name" {
  description = "Name of the existing EKS cluster to deploy add-ons into."
  type        = string
  default     = "flink-poc"
}

variable "github_repo" {
  description = "GitHub repository in 'owner/repo' format whose Actions workflows will assume the GHA IAM role."
  type        = string
}

variable "flink_state_bucket" {
  description = "Name of the S3 bucket used for Flink checkpoints and savepoints."
  type        = string
  default     = "flink-poc-state"
}
