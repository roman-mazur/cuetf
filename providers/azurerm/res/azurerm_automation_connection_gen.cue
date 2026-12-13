package res

azurerm_automation_connection: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_automation_connection")
	close({
		timeouts?: #timeouts

		// The name of the Automation Account in which the Connection is created.
		automation_account_name!: string

		// A description for this Connection.
		description?: string
		id?:          string

		// The name of the Connection.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The type of the Connection - can be either builtin type such as `Azure`,
		// `AzureClassicCertificate`, and `AzureServicePrincipal`, or a user defined
		// types.
		type!: string

		// A mapping of key value pairs passed to the connection. Different `type` needs
		// different parameters in the `values`.
		values!: [string]: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
