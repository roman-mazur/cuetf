package data

cloudflare_zero_trust_risk_behavior: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/cloudflare_zero_trust_risk_behavior")
	close({
		account_id!: string

		// Risk behaviors, keyed by behavior ID.
		behaviors?: [string]: close({
			// Explains what the behavior detects.
			description?: string

			// Whether the behavior counts toward the risk score.
			enabled?: bool

			// Display name of the behavior.
			name?: string

			// Risk score points of a behavior.
			points?: number

			// Risk level of a behavior or an event.
			// Available values: "info", "low", "medium", "high".
			risk_level?: string
		})
	})
}
