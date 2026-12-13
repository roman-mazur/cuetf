package data

cloudflare_email_routing_rules: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/cloudflare_email_routing_rules")
	close({
		// Filter by enabled routing rules.
		enabled?: bool

		// Max items to fetch, default: 1000
		max_items?: number

		// The items returned by the data source
		result?: matchN(1, [close({
			// List actions patterns.
			actions?: matchN(1, [close({
				// Type of supported action.
				// Available values: "drop", "forward", "worker".
				type?: string

				// List of values for the action. Currently limited to a single value.
				value?: [...string]
			}), [...close({
				// Type of supported action.
				// Available values: "drop", "forward", "worker".
				type?: string

				// List of values for the action. Currently limited to a single value.
				value?: [...string]
			})]])

			// Routing rule status.
			enabled?: bool

			// Matching patterns to forward to your actions. Creating or updating a rule
			// requires exactly one matcher.
			matchers?: matchN(1, [close({
				// Field for type matcher. Required for `literal` matchers, and must be `to`.
				// Available values: "to".
				field?: string

				// Type of matcher.
				// Available values: "all", "literal".
				type?: string

				// Value for matcher.
				value?: string
			}), [...close({
				// Field for type matcher. Required for `literal` matchers, and must be `to`.
				// Available values: "to".
				field?: string

				// Type of matcher.
				// Available values: "all", "literal".
				type?: string

				// Value for matcher.
				value?: string
			})]])

			// Routing rule identifier.
			id?: string

			// Routing rule name.
			name?: string

			// Priority of the routing rule.
			priority?: number
		}), [...close({
			// List actions patterns.
			actions?: matchN(1, [close({
				// Type of supported action.
				// Available values: "drop", "forward", "worker".
				type?: string

				// List of values for the action. Currently limited to a single value.
				value?: [...string]
			}), [...close({
				// Type of supported action.
				// Available values: "drop", "forward", "worker".
				type?: string

				// List of values for the action. Currently limited to a single value.
				value?: [...string]
			})]])

			// Routing rule status.
			enabled?: bool

			// Matching patterns to forward to your actions. Creating or updating a rule
			// requires exactly one matcher.
			matchers?: matchN(1, [close({
				// Field for type matcher. Required for `literal` matchers, and must be `to`.
				// Available values: "to".
				field?: string

				// Type of matcher.
				// Available values: "all", "literal".
				type?: string

				// Value for matcher.
				value?: string
			}), [...close({
				// Field for type matcher. Required for `literal` matchers, and must be `to`.
				// Available values: "to".
				field?: string

				// Type of matcher.
				// Available values: "all", "literal".
				type?: string

				// Value for matcher.
				value?: string
			})]])

			// Routing rule identifier.
			id?: string

			// Routing rule name.
			name?: string

			// Priority of the routing rule.
			priority?: number
		})]])

		// Identifier.
		zone_id?: string
	})
}
