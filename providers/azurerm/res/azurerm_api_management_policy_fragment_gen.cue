package res

azurerm_api_management_policy_fragment: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_api_management_policy_fragment")
	close({
		timeouts?: #timeouts

		// The ID of the API Management Service.
		api_management_id!: string

		// The description for the Policy Fragment.
		description?: string

		// The format of the Policy Fragment.
		format?: string
		id?:     string

		// The name which should be used for this API Management Policy Fragment.
		name!: string

		// The value of the Policy Fragment.
		value!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
