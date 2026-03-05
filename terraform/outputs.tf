output "gha_role_arn" {
  description = "ARN of the IAM role assumed by GitHub Actions. Set this as the GHA_ROLE_ARN repository variable."
  value       = aws_iam_role.gha.arn
}

output "cert_manager_namespace" {
  description = "Kubernetes namespace where cert-manager is deployed."
  value       = helm_release.cert_manager.namespace
}

output "flink_operator_namespace" {
  description = "Kubernetes namespace where the Flink Kubernetes Operator is deployed."
  value       = helm_release.flink_operator.namespace
}

output "flink_state_bucket_name" {
  description = "Name of the S3 bucket used for Flink checkpoints and savepoints."
  value       = aws_s3_bucket.flink_state.id
}

output "flink_operator_irsa_role_arn" {
  description = "ARN of the IRSA role to annotate on the flink-kubernetes-operator service account."
  value       = aws_iam_role.flink_operator_irsa.arn
}
