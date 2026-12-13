package data

cloudflare_security_insights_configuration: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/cloudflare_security_insights_configuration")
	close({
		// Identifier.
		account_id!: string

		// Identifier.
		id?: string

		// Whether on-demand and scheduled scans are enabled for the account.
		scans_enabled?: bool
	})
}
