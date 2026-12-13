package res

azurerm_key_vault_secret: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_key_vault_secret")
	close({
		timeouts?: #timeouts

		// The content type for the Key Vault Secret.
		content_type?: string

		// Expiration UTC datetime (Y-m-d'T'H:M:S'Z').
		expiration_date?: string
		id?:              string

		// The ID of the Key Vault.
		key_vault_id!: string

		// The name of the Key Vault Secret.
		name!: string

		// Key not usable before the provided UTC datetime (Y-m-d'T'H:M:S'Z').
		not_before_date?: string

		// The (Versioned) ID for this Key Vault Secret. This property points to a
		// specific version of a Key Vault Secret, as such using this won't auto-rotate
		// values if used in other Azure Services.
		resource_id?: string

		// The Versionless ID of the Key Vault Secret. This property allows other Azure
		// Services (that support it) to auto-rotate their value when the Key Vault
		// Secret is updated.
		resource_versionless_id?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The value of the Key Vault Secret.
		value?: string

		// The value of the Key Vault Secret.
		value_wo?: string

		// An integer value used to trigger an update for `value_wo`. This property
		// should be incremented when updating `value_wo`.
		value_wo_version?: number

		// The current version of the Key Vault Secret.
		version?: string

		// The Base ID of the Key Vault Secret.
		versionless_id?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
