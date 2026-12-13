package data

azurerm_api_management_api: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_api_management_api")
	close({
		timeouts?:            #timeouts
		api_management_name!: string

		// A description of the API Management API, which may include HTML formatting tags.
		description?: string

		// The display name of the API.
		display_name?: string

		// Whether this is the current API Revision.
		is_current?: bool
		id?:         string

		// Whether this API Revision is online/accessible via the Gateway.
		is_online?: bool

		// The name of the API Management API.
		name!: string

		// The Path for this API Management API.
		path?: string

		// A list of protocols the operations in this API can be invoked.
		protocols?: [...string]

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The Revision of the API Management API.
		revision!: string

		// Absolute URL of the backend service implementing this API.
		service_url?: string

		// Whether this API exposes a SOAP frontend, rather than an HTTP frontend.
		soap_pass_through?: bool

		// Whether this API requires a subscription key.
		subscription_required?: bool

		// The Version number of this API, if this API is versioned.
		version?: string
		subscription_key_parameter_names?: [...close({
			header?: string
			query?:  string
		})]

		// The ID of the Version Set which this API is associated with.
		version_set_id?: string
	})

	#timeouts: close({read?: string})
}
