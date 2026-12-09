variable "key_vault_certificate_issuer_lookup" {
  description = <<EOT
Map of key_vault_certificate_issuer_lookup, attributes below
Required:
    - key_vault_id
    - name
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    key_vault_id = string
    name         = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.key_vault_certificate_issuer_lookup : (
        can(regex("^[0-9a-zA-Z-]+$", v.name))
      )
    ])
    error_message = "[from validate.CertificateIssuerName: must match ^[0-9a-zA-Z-]+$]"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

