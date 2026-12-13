package data

cloudflare_stream_key: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/cloudflare_stream_key")
	close({
		// Identifier.
		account_id?: string

		// The date and time a signing key was created.
		created?: string

		// Identifier.
		id?: string

		// The unique identifier for the signing key. Set it to select a key of the
		// account. When it is not set, the account's only key is used. It is required
		// when the account has several keys, since none is preferred.
		key_id?: string
	})
}
