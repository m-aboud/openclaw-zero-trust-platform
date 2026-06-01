output "secure_api_role_arn" {
  description = "IAM role ARN for secure-api Kubernetes workload identity."
  value       = module.secure_api_irsa.role_arn
}
