package res

azurerm_api_management_group_user: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_api_management_group_user")
	close({
		timeouts?:            #timeouts
		api_management_name!: string

		// The Name of the API Management Group within the API Management Service.
		group_name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string
		id?:                  string

		// The ID of the API Management User which should be assigned to this API Management Group.
		user_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
