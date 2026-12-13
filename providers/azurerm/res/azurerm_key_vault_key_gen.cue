package res

import "list"

azurerm_key_vault_key: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_key_vault_key")
	close({
		release_policy?:  matchN(1, [#release_policy, list.MaxItems(1) & [...#release_policy]])
		rotation_policy?: matchN(1, [#rotation_policy, list.MaxItems(1) & [...#rotation_policy]])
		timeouts?:        #timeouts

		// The curve to use when creating an `EC` key. This field will be required in a
		// future release if `key_type` is `EC` or `EC-HSM`. The API will.
		curve?: string

		// The RSA public exponent of this Key Vault Key.
		e?: string

		// Expiration UTC datetime (Y-m-d'T'H:M:S'Z').
		expiration_date?: string
		id?:              string

		// A list of JSON web key operations. These values are case-sensitive.
		key_opts!: [...string]

		// The Size of the RSA key to create in bytes. For example, 1024 or 2048.
		// *Note*: This field is required if `key_type` is `RSA` or `RSA-HSM`.
		key_size?: number

		// The Key Type to use for this Key Vault Key.
		key_type!: string

		// The ID of the Key Vault.
		key_vault_id!: string

		// The RSA modulus of this Key Vault Key.
		n?: string

		// The name of the Key Vault Key.
		name!: string

		// Key not usable before the provided UTC datetime (Y-m-d'T'H:M:S'Z').
		not_before_date?: string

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

		// A mapping of tags which should be assigned to the resource.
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

	#release_policy: close({
		// Whether this policy is immutable.
		immutable?: bool

		// The policy contents in JSON format.
		json!: string
	})

	#rotation_policy: close({
		automatic?: matchN(1, [
			_#defs."/$defs/rotation_policy/$defs/automatic",
			list.MaxItems(1) & [..._#defs."/$defs/rotation_policy/$defs/automatic"],
		])

		// Expire a Key Vault Key after given duration as an [ISO 8601
		// duration](https://en.wikipedia.org/wiki/ISO_8601#Durations).
		expire_after?: string

		// Notify at a given duration before expiry as an [ISO 8601
		// duration](https://en.wikipedia.org/wiki/ISO_8601#Durations).
		notify_before_expiry?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/rotation_policy/$defs/automatic": close({
		// Rotate automatically at a duration after create as an [ISO 8601
		// duration](https://en.wikipedia.org/wiki/ISO_8601#Durations).
		time_after_creation?: string

		// Rotate automatically at a duration before expiry as an [ISO 8601
		// duration](https://en.wikipedia.org/wiki/ISO_8601#Durations).
		time_before_expiry?: string
	})
}
