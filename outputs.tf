output "enabled" {
  description = "Whether the module is enabled"
  value       = local.enabled
}

output "id" {
  description = "ID of the Origin Access Control"
  value       = try(aws_cloudfront_origin_access_control.this[0].id, null)
}

output "etag" {
  description = "Current version of the OAC"
  value       = try(aws_cloudfront_origin_access_control.this[0].etag, null)
}
