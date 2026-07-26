output "enabled" {
  description = "Whether the module is enabled"
  value       = local.enabled
}

output "id" {
  description = "ID of the Route53 record"
  value       = try(aws_route53_record.this[0].id, null)
}

output "fqdn" {
  description = "FQDN of the record"
  value       = try(aws_route53_record.this[0].fqdn, null)
}

output "name" {
  description = "Name of the record"
  value       = try(aws_route53_record.this[0].name, null)
}
