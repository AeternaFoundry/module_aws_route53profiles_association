resource "aws_route53profiles_association" "route53profiles_associations" {
  for_each = var.route53profiles_associations

  name        = each.value.name
  profile_id  = each.value.profile_id
  resource_id = each.value.resource_id
  region      = each.value.region
  tags        = each.value.tags

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      update = timeouts.value.update
    }
  }
}

