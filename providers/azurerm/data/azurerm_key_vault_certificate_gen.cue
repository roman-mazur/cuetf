package data

azurerm_key_vault_certificate: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_key_vault_certificate")
	close({
		timeouts?: #timeouts

		// The raw Key Vault Certificate data represented as a hexadecimal string.
		certificate_data?: string

		// The raw Key Vault Certificate data represented as a base64 string.
		certificate_data_base64?: string
		certificate_policy?: [...close({
			issuer_parameters?: [...close({name?: string})]
			key_properties?: [...close({
				curve?:      string
				exportable?: bool
				key_size?:   number
				key_type?:   string
				reuse_key?:  bool
			})]
			lifetime_action?: [...close({
				action?: [...close({action_type?: string})]
				trigger?: [...close({
					days_before_expiry?:  number
					lifetime_percentage?: number
				})]
			})]
			secret_properties?: [...close({content_type?: string})]
			x509_certificate_properties?: [...close({
				extended_key_usage?: [...string]
				key_usage?:          [...string]
				subject?:            string
				subject_alternative_names?: [...close({
					dns_names?: [...string]
					emails?:    [...string]
					upns?:      [...string]
				})]
				validity_in_months?: number
			})]
		})]

		// Expiry date of certificate in RFC3339 format.
		expires?: string

		// The ID of the Key Vault.
		key_vault_id!: string
		id?:           string

		// The name of the Key Vault Certificate.
		name!: string

		// Not Before date of certificate in RFC3339 format.
		not_before?: string

		// The (Versioned) ID for this Key Vault Certificate. This property points to a
		// specific version of a Key Vault Certificate, as such using this won't
		// auto-rotate values if used in other Azure Services.
		resource_manager_id?: string

		// The Versionless ID of the Key Vault Certificate. This property allows other
		// Azure Services (that support it) to auto-rotate their value when the Key
		// Vault Certificate is updated.
		resource_manager_versionless_id?: string

		// The ID of the associated Key Vault Secret.
		secret_id?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// The X509 Thumbprint of the Key Vault Certificate represented as a hexadecimal string.
		thumbprint?: string

		// The version of the certificate to look up.
		version?: string

		// The Base ID of the Key Vault Certificate.
		versionless_id?: string

		// The Base ID of the Key Vault Secret.
		versionless_secret_id?: string
	})

	#timeouts: close({read?: string})
}
