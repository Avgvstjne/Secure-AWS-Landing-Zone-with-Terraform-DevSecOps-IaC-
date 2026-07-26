data "aws_iam_policy_document" "landing_zone_policy" {
  statement {
    sid    = "CloudTrailPermissions"
    effect = "Allow"
    actions = [
      "cloudtrail:GetTrailStatus",
      "cloudtrail:DescribeTrails",
      "cloudtrail:LookupEvents"
    ]
    resources = ["*"]
  }
  statement {
    sid    = "CloudWatchLogsRead"
    effect = "Allow"
    actions = [
      "logs:DescribeLogGroups",
      "logs:DescribeLogStreams",
      "logs:GetLogEvents"
    ]
    resources = ["*"]
  }
}
resource "aws_iam_policy" "landing_zone_policy" {
  name        = "${var.project_name}-least-privilege"
  description = "Least Privilege policy for monitoring the landing zone"
  policy      = data.aws_iam_policy_document.landing_zone_policy.json
}