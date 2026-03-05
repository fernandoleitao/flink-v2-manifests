resource "aws_s3_bucket" "flink_state" {
  bucket = var.flink_state_bucket
}

resource "aws_s3_bucket_lifecycle_configuration" "flink_state" {
  bucket = aws_s3_bucket.flink_state.id

  rule {
    id     = "expire-checkpoints"
    status = "Enabled"

    expiration {
      days = 30
    }
  }
}

# ── IRSA: allow flink-kubernetes-operator to read/write checkpoints ──────────

data "aws_iam_policy_document" "flink_operator_irsa_assume" {
  statement {
    effect  = "Allow"
    actions = ["sts:AssumeRoleWithWebIdentity"]

    principals {
      type        = "Federated"
      identifiers = [local.oidc_provider_arn]
    }

    condition {
      test     = "StringEquals"
      variable = "${local.oidc_host}:sub"
      values   = ["system:serviceaccount:flink-kubernetes-operator:flink-kubernetes-operator"]
    }

    condition {
      test     = "StringEquals"
      variable = "${local.oidc_host}:aud"
      values   = ["sts.amazonaws.com"]
    }
  }
}

resource "aws_iam_role" "flink_operator_irsa" {
  name               = "flink-operator-irsa"
  assume_role_policy = data.aws_iam_policy_document.flink_operator_irsa_assume.json
}

data "aws_iam_policy_document" "flink_operator_s3" {
  statement {
    effect  = "Allow"
    actions = ["s3:ListBucket"]
    resources = [aws_s3_bucket.flink_state.arn]
  }

  statement {
    effect  = "Allow"
    actions = ["s3:GetObject", "s3:PutObject", "s3:DeleteObject"]
    resources = ["${aws_s3_bucket.flink_state.arn}/*"]
  }
}

resource "aws_iam_role_policy" "flink_operator_s3" {
  name   = "flink-operator-s3-policy"
  role   = aws_iam_role.flink_operator_irsa.id
  policy = data.aws_iam_policy_document.flink_operator_s3.json
}
