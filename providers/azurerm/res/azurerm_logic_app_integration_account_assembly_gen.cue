package res

azurerm_logic_app_integration_account_assembly: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_logic_app_integration_account_assembly")
	close({
		timeouts?: #timeouts

		// The name of the Logic App Integration Account Assembly.
		assembly_name!: string

		// The version of the Logic App Integration Account Assembly.
		assembly_version?: string

		// The content of the Logic App Integration Account Assembly.
		content?: string

		// The content link URI of the Logic App Integration Account Assembly.
		content_link_uri?: string
		id?:               string

		// The name of the Logic App Integration Account.
		integration_account_name!: string

		// The metadata of the Logic App Integration Account Assembly.
		metadata?: [string]: string

		// The name which should be used for this Logic App Integration Account Assembly Artifact.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
