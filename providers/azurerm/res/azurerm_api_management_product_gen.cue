package res

azurerm_api_management_product: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_api_management_product")
	close({
		timeouts?:            #timeouts
		api_management_name!: string

		// Whether subscribers need to be approved before being able to use the Product.
		approval_required?: bool

		// A description of this Product, which may include HTML formatting tags.
		description?: string

		// The Display Name for this API Management Product.
		display_name!: string

		// The Identifier for this Product, which must be unique within the API Management Service.
		product_id!: string
		id?:         string

		// Whether this Product is published.
		published!: bool

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// Whether a Subscription is required to access API's included in this Product.
		subscription_required?: bool

		// The number of subscriptions a user can have to this Product at the same time.
		subscriptions_limit?: number

		// The Terms and Conditions for this Product, which must be accepted by
		// Developers before they can begin the Subscription process.
		terms?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
