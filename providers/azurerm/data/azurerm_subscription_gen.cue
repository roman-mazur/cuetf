package data

azurerm_subscription: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_subscription")
	close({
		timeouts?: #timeouts

		// The subscription display name.
		display_name?: string
		id?:           string

		// The subscription location placement ID.
		location_placement_id?: string

		// The subscription quota ID.
		quota_id?: string

		// The subscription spending limit.
		spending_limit?: string

		// The subscription state.
		state?: string

		// The ID of the subscription. If this argument is omitted, the subscription ID
		// of the current Azure Resource Manager provider is used.
		subscription_id?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// The subscription tenant ID.
		tenant_id?: string
	})

	#timeouts: close({read?: string})
}
