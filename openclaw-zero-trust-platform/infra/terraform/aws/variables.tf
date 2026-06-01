variable "aws_region" {
  description = "AWS region for IAM and platform resources."
  type        = string
  default     = "me-south-1"
}

variable "cluster_oidc_provider_arn" {
  description = "EKS OIDC provider ARN used for IRSA trust."
  type        = string
}

variable "cluster_oidc_provider_url" {
  description = "EKS OIDC provider URL without https://."
  type        = string
}

variable "namespace" {
  description = "Kubernetes namespace for secure API."
  type        = string
  default     = "openclaw-zero-trust"
}

variable "service_account_name" {
  description = "Kubernetes service account bound to the IAM role."
  type        = string
  default     = "secure-api"
}
