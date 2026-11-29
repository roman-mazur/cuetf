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

		// Is this the current API Revision?
		is_current?: bool
		id?:         string

		// Is this API Revision online/accessible via the Gateway?
		is_online?: bool

		// The name of the API Management API.
		name!: string

		// The Path for this API Management API.
		path?: string

		// A list of protocols the operations in this API can be invoked.
		protocols?: [...string]

		// The Revision of the API Management API.
		revision!: string

		// Absolute URL of the backend service implementing this API.
		service_url?:         string
		resource_group_name!: string

		// Should this API expose a SOAP frontend, rather than an HTTP frontend?
		soap_pass_through?: bool

		// Should this API require a subscription key?
		subscription_required?: bool

		// The Version number of this API, if this API is versioned.
		version?: string

		// The ID of the Version Set which this API is associated with.
		version_set_id?: string
		subscription_key_parameter_names?: [...close({
			header?: string
			query?:  string
		})]
	})

	#timeouts: close({read?: string})
}
