resource "aws_route53_record" "this" {
  count = module.this.enabled ? 1 : 0

  zone_id = var.zone_id
  name    = var.record_name
  type    = var.record_type

  ttl     = var.is_alias ? null : var.ttl
  records = var.is_alias ? null : var.records

  dynamic "alias" {
    for_each = var.is_alias ? [1] : []
    content {
      name                   = var.alias_name
      zone_id                = var.alias_zone_id
      evaluate_target_health = var.evaluate_target_health
    }
  }
}

# Releases before v1.1.0 kept alias records at aws_route53_record.alias. The move
# stops an upgrade from destroying and recreating a live DNS record.
moved {
  from = aws_route53_record.alias
  to   = aws_route53_record.this
}
