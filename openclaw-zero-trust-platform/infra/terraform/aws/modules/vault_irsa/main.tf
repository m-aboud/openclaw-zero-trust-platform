data "aws_iam_policy_document" "assume_role" {
  statement {
    effect = "Allow"

    principals {
      type        = "Federated"
      identifiers = [var.cluster_oidc_provider_arn]
    }

    actions = ["sts:AssumeRoleWithWebIdentity"]

    condition {
      test     = "StringEquals"
      variable = "${var.cluster_oidc_provider_url}:sub"
      values   = ["system:serviceaccount:${var.namespace}:${var.service_account_name}"]
    }
  }
}

resource "aws_iam_role" "this" {
  name               = "openclaw-secure-api-irsa"
  assume_role_policy = data.aws_iam_policy_document.assume_role.json

  tags = {
    Project     = "openclaw-zero-trust-platform"
    Control     = "least-privilege"
    ManagedBy   = "terraform"
  }
}

data "aws_iam_policy_document" "runtime" {
  statement {
    sid       = "ReadOwnKmsMetadataOnly"
    effect    = "Allow"
    actions   = ["kms:DescribeKey"]
    resources = ["*"]
  }

  statement {
    sid       = "DenyPrivilegeEscalation"
    effect    = "Deny"
    actions   = ["iam:*", "sts:AssumeRole"]
    resources = ["*"]
  }
}

resource "aws_iam_policy" "runtime" {
  name        = "openclaw-secure-api-runtime"
  description = "Minimal runtime permissions for secure-api workload."
  policy      = data.aws_iam_policy_document.runtime.json
}

resource "aws_iam_role_policy_attachment" "runtime" {
  role       = aws_iam_role.this.name
  policy_arn = aws_iam_policy.runtime.arn
}
