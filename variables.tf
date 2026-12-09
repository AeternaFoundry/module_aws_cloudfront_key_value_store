variable "cloudfront_key_value_stores" {
  description = <<EOT
Map of cloudfront_key_value_stores, attributes below
Required:
    - name
Optional:
    - comment
    - tags
    - timeouts (block):
        - create (optional)
EOT

  type = map(object({
    name    = string
    comment = optional(string)
    tags    = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
    }))
  }))
}

