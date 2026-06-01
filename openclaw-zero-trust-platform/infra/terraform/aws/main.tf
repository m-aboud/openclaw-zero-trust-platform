module "secure_api_irsa" {
  source = "./modules/vault_irsa"

  cluster_oidc_provider_arn = var.cluster_oidc_provider_arn
  cluster_oidc_provider_url = var.cluster_oidc_provider_url
  namespace                 = var.namespace
  service_account_name      = var.service_account_name
}
