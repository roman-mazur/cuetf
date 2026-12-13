package res

cloudflare_security_insights_configuration: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/cloudflare_security_insights_configuration")
	close({
		// Identifier.
		account_id!: string

		// Identifier.
		id?: string

		// Enable or disable scans for the account.
		scans_enabled!: bool
	})
}
