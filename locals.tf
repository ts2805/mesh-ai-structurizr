locals {
  resource_prefix = "${var.name}-${var.environment}"

  common_tags = merge(
    {
      Application = "structurizr"
      Environment = var.environment
    },
    var.tags
  )
}
