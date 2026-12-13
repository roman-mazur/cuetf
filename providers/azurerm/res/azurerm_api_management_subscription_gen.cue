package res

azurerm_api_management_subscription: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_api_management_subscription")
	close({
		timeouts?: #timeouts

		// Whether tracing can be enabled.
		allow_tracing?: bool

		// The ID of the API which should be assigned to this Subscription.
		api_id?:              string
		api_management_name!: string

		// The display name of this Subscription.
		display_name!: string

		// The primary subscription key to use for the subscription.
		primary_key?: string
		id?:          string

		// The ID of the Product which should be assigned to this Subscription.
		product_id?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The secondary subscription key to use for the subscription.
		secondary_key?: string

		// The state of this Subscription.
		state?: string

		// An Identifier which should used as the ID of this Subscription. If not
		// specified a new Subscription ID will be generated.
		subscription_id?: string

		// The ID of the User which should be assigned to this Subscription.
		user_id?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
