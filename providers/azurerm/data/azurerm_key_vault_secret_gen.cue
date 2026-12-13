package data

azurerm_key_vault_secret: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_key_vault_secret")
	close({
		timeouts?: #timeouts

		// The content type for the Key Vault Secret.
		content_type?: string

		// The date and time at which the Key Vault Secret expires and is no longer valid.
		expiration_date?: string
		id?:              string

		// The ID of the Key Vault.
		key_vault_id!: string

		// The name of the Key Vault Secret.
		name!: string

		// The earliest date at which the Key Vault Secret can be used.
		not_before_date?: string

		// The (Versioned) ID for this Key Vault Secret. This property points to a
		// specific version of a Key Vault Secret, as such using this won't auto-rotate
		// values if used in other Azure Services.
		resource_id?: string

		// The Versionless ID of the Key Vault Secret. This property allows other Azure
		// Services (that support it) to auto-rotate their value when the Key Vault
		// Secret is updated.
		resource_versionless_id?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// The value of the Key Vault Secret.
		value?: string

		// The version of the Key Vault Secret.
		version?: string

		// The Versionless ID of the Key Vault Secret. This can be used to always get
		// latest secret value, and enable fetching automatically rotating secrets.
		versionless_id?: string
	})

	#timeouts: close({read?: string})
}
