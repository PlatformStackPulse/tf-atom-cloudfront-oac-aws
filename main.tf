resource "aws_cloudfront_origin_access_control" "this" {
  count = module.this.enabled ? 1 : 0

  name                              = module.this.id
  origin_access_control_origin_type = var.origin_type
  signing_behavior                  = var.signing_behavior
  signing_protocol                  = "sigv4"
  description                       = var.description
}
