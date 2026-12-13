package data

cloudflare_waf_payload_logging_key: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/cloudflare_waf_payload_logging_key")
	close({
		// The Account ID to use for this endpoint. Mutually exclusive with the Zone ID.
		account_id?: string

		// Defines the X25519 public key, as standard base64 of exactly 32 bytes, that
		// encrypts matched payloads. Cloudflare stores only the public key; keep the
		// private key to decrypt logged payloads.
		public_key?: string

		// The Zone ID to use for this endpoint. Mutually exclusive with the Account ID.
		zone_id?: string
	})
}
