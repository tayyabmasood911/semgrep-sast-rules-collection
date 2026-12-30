# ruleid: terraform-security-group-ingress-anywhere
resource "aws_security_group_rule" "bad_ssh" {
  type        = "ingress"
  from_port   = 22
  to_port     = 22
  protocol    = "tcp"
  cidr_blocks = ["0.0.0.0/0"]
  security_group_id = "sg-123456"
}

# ok: terraform-security-group-ingress-anywhere
resource "aws_security_group_rule" "good_ssh" {
  type        = "ingress"
  from_port   = 22
  to_port     = 22
  protocol    = "tcp"
  cidr_blocks = ["10.0.0.0/8"]
  security_group_id = "sg-123456"
}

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
