data "aws_iam_policy_document" "bad_policy" {
  # ruleid: terraform-iam-wildcard-action-privilege-escalation
  statement {
    actions   = ["*"]
    resources = ["*"]
  }
}

data "aws_iam_policy_document" "good_policy" {
  # ok: terraform-iam-wildcard-action-privilege-escalation
  statement {
    actions   = ["s3:GetObject"]
    resources = ["arn:aws:s3:::example-bucket/*"]
  }
}
