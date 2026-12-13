package res

cloudflare_zero_trust_risk_behavior: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/cloudflare_zero_trust_risk_behavior")
	close({
		account_id!: string

		// Settings for each behavior to update, keyed by behavior ID.
		behaviors!: [string]: close({
			// Whether the behavior counts toward the risk score.
			enabled!: bool

			// Risk score points of the behavior. A null value is the same as an omitted value.
			points?: number

			// Risk level of a behavior or an event.
			// Available values: "info", "low", "medium", "high".
			risk_level?: string
		})
	})
}
