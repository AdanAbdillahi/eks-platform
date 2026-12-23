data "aws_route53_zone" "this" {
  name         = var.hosted_zone_name
  private_zone = false
}

# --- AWS Load Balancer Controller ---
module "lb_controller_pod_identity" {
  source = "../../modules/pod-identity"

  name            = "${var.cluster_name}-aws-lb-controller"
  cluster_name    = module.eks.cluster_name
  namespace       = "kube-system"
  service_account = "aws-load-balancer-controller"
  policy_json     = file("${path.module}/policies/aws-lb-controller.json")
}

# --- ExternalDNS ---
data "aws_iam_policy_document" "external_dns" {
  statement {
    sid       = "ManageRecordsInZone"
    actions   = ["route53:ChangeResourceRecordSets", "route53:ListResourceRecordSets"]
    resources = [data.aws_route53_zone.this.arn]
  }

  statement {
    sid       = "DiscoverZones"
    actions   = ["route53:ListHostedZones", "route53:ListTagsForResources"]
    resources = ["*"]
  }
}

module "external_dns_pod_identity" {
  source = "../../modules/pod-identity"

  name            = "${var.cluster_name}-external-dns"
  cluster_name    = module.eks.cluster_name
  namespace       = "external-dns"
  service_account = "external-dns"
  policy_json     = data.aws_iam_policy_document.external_dns.json
}

# --- cert-manager (DNS-01) ---
data "aws_iam_policy_document" "cert_manager" {
  statement {
    sid       = "CheckChangeStatus"
    actions   = ["route53:GetChange"]
    resources = ["arn:aws:route53:::change/*"]
  }

  statement {
    sid       = "AcmeChallengeRecordsOnly"
    actions   = ["route53:ChangeResourceRecordSets", "route53:ListResourceRecordSets"]
    resources = [data.aws_route53_zone.this.arn]

    condition {
      test     = "ForAllValues:StringLike"
      variable = "route53:ChangeResourceRecordSetsNormalizedRecordNames"
      values   = ["_acme-challenge.${var.domain}", "_acme-challenge.*.${var.domain}"]
    }
  }

  statement {
    sid       = "FindZone"
    actions   = ["route53:ListHostedZonesByName"]
    resources = ["*"]
  }
}

module "cert_manager_pod_identity" {
  source = "../../modules/pod-identity"

  name            = "${var.cluster_name}-cert-manager"
  cluster_name    = module.eks.cluster_name
  namespace       = "cert-manager"
  service_account = "cert-manager"
  policy_json     = data.aws_iam_policy_document.cert_manager.json
}