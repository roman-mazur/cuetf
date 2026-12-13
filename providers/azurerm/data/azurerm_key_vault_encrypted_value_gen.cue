package data

azurerm_key_vault_encrypted_value: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_key_vault_encrypted_value")
	close({
		timeouts?: #timeouts

		// The Algorithm which should be used to Decrypt/Encrypt this Value.
		algorithm!: string

		// The Base64URL decoded string of `plain_text_value`. Because the API would
		// remove padding characters of `plain_text_value` when encrypting, this
		// attribute is useful to get the original value.
		decoded_plain_text_value?: string

		// The Base64 URL Encoded Encrypted Data which should be decrypted into `plain_text_value`.
		encrypted_data?: string
		id?:             string

		// The ID of the Key Vault Key which should be used to Decrypt/Encrypt this Value.
		key_vault_key_id!: string

		// The plain-text value which should be Encrypted into `encrypted_data`.
		plain_text_value?: string
	})

	#timeouts: close({read?: string})
}
