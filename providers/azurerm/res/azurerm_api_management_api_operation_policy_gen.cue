package res

azurerm_api_management_api_operation_policy: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_api_management_api_operation_policy")
	close({
		timeouts?:            #timeouts
		api_management_name!: string

		// The name of the API within the API Management Service where the Operation exists.
		api_name!: string

		// The operation identifier within an API. Must be unique in the current API
		// Management service instance.
		operation_id!: string
		id?:           string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The XML Content for this Policy.
		xml_content?: string

		// A link to a Policy XML Document, which must be publicly available.
		xml_link?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
