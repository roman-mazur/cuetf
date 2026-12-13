package data

cloudflare_email_routing_rule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/cloudflare_email_routing_rule")
	close({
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
		filter?: close({
			// Filter by enabled routing rules.
			enabled?: bool
		})

		// Routing rule identifier.
		id?: string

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

		// Routing rule name.
		name?: string

		// Priority of the routing rule.
		priority?: number

		// Routing rule identifier.
		rule_identifier?: string

		// Who manages the rule. `api` covers dashboard, generic API, and Terraform;
		// `wrangler` means the rule is managed by a Worker's wrangler.jsonc. Defaults
		// to `api` when omitted on write.
		// Available values: "api", "wrangler".
		source?: string

		// Identifier.
		zone_id?: string
	})
}
