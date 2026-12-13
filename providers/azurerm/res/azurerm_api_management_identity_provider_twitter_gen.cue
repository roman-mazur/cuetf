package res

azurerm_api_management_identity_provider_twitter: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_api_management_identity_provider_twitter")
	close({
		timeouts?: #timeouts

		// App Consumer API key for Twitter.
		api_key!:             string
		api_management_name!: string

		// App Consumer API secret key for Twitter.
		api_secret_key!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string
		id?:                  string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
