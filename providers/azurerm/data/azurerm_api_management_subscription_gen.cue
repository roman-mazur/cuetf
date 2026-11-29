package data

azurerm_api_management_subscription: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_api_management_subscription")
	close({
		timeouts?: #timeouts

		// Whether tracing is enabled.
		allow_tracing?: bool

		// The ID of the API assigned to this Subscription.
		api_id?: string

		// The ID of the API Management Service in which this Subscription exists.
		api_management_id!: string

		// The display name of this Subscription.
		display_name?: string
		id?:           string

		// The primary key for this subscription.
		primary_key?: string

		// The ID of the Product assigned to this Subscription.
		product_id?: string

		// The secondary key for this subscription.
		secondary_key?: string

		// The state of this Subscription.
		state?: string

		// The Identifier for the API Management Subscription.
		subscription_id!: string

		// The ID of the User assigned to this Subscription.
		user_id?: string
	})

	#timeouts: close({read?: string})
}
