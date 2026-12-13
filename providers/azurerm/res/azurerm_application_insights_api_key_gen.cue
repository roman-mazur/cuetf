package res

azurerm_application_insights_api_key: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_application_insights_api_key")
	close({
		timeouts?: #timeouts

		// The API Key secret.
		api_key?: string

		// The ID of the Application Insights component on which the API key operates.
		application_insights_id!: string
		id?:                      string

		// The name of the Application Insights API key.
		name!: string

		// The list of read permissions granted to the API key. These values are case sensitive.
		read_permissions?: [...string]

		// The list of write permissions granted to the API key. These values are case sensitive.
		write_permissions?: [...string]
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
