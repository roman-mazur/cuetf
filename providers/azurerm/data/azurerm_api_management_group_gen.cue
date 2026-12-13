package data

azurerm_api_management_group: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_api_management_group")
	close({
		timeouts?:            #timeouts
		api_management_name!: string

		// The description of this API Management Group.
		description?: string

		// The display name of this API Management Group.
		display_name?: string

		// The identifier of the external Group.
		external_id?: string

		// The Name of the API Management Group.
		name!: string
		id?:   string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The type of this API Management Group, such as `custom` or `external`.
		type?: string
	})

	#timeouts: close({read?: string})
}
