package res

azurerm_bot_connection: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_bot_connection")
	close({
		timeouts?: #timeouts

		// The name of the Bot Resource this connection will be associated with.
		bot_name!: string

		// The Client ID that will be used to authenticate with the service provider.
		client_id!: string

		// The Client Secret that will be used to authenticate with the service provider.
		client_secret!: string
		id?:            string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Bot Connection.
		name!: string

		// A map of additional parameters to apply to the connection.
		parameters?: [string]: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The Scopes at which the connection should be applied.
		scopes?: string

		// The name of the service provider that will be associated with this connection.
		service_provider_name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
