package data

azurerm_key_vault_key: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_key_vault_key")
	close({
		timeouts?: #timeouts

		// The EC Curve name of this Key Vault Key.
		curve?: string

		// The RSA public exponent of this Key Vault Key.
		e?:  string
		id?: string

		// A list of JSON web key operations assigned to this Key Vault Key.
		key_opts?: [...string]

		// The Size of this Key Vault Key.
		key_size?: number

		// The Key Type of this Key Vault Key.
		key_type?: string

		// The ID of the Key Vault.
		key_vault_id!: string

		// The RSA modulus of this Key Vault Key.
		n?: string

		// The name of the Key Vault Key.
		name!: string

		// The OpenSSH encoded public key of this Key Vault Key.
		public_key_openssh?: string

		// The PEM encoded public key of this Key Vault Key.
		public_key_pem?: string

		// The (Versioned) ID for this Key Vault Key. This property points to a specific
		// version of a Key Vault Key, as such using this won't auto-rotate values if
		// used in other Azure Services.
		resource_id?: string

		// The Versionless ID of the Key Vault Key. This property allows other Azure
		// Services (that support it) to auto-rotate their value when the Key Vault Key
		// is updated.
		resource_versionless_id?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// The current version of the Key Vault Key.
		version?: string

		// The Base ID of the Key Vault Key.
		versionless_id?: string

		// The EC X component of this Key Vault Key.
		x?: string

		// The EC Y component of this Key Vault Key.
		y?: string
	})

	#timeouts: close({read?: string})
}
