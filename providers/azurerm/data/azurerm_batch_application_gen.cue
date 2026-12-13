package data

azurerm_batch_application: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_batch_application")
	close({
		timeouts?: #timeouts

		// The name of the Batch Account.
		account_name!: string

		// Whether packages within the application may be overwritten using the same version string.
		allow_updates?: bool

		// The package to use if a client requests the application but does not specify a version.
		default_version?: string

		// The display name for the application.
		display_name?: string
		id?:           string

		// The name of the Application.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string
	})

	#timeouts: close({read?: string})
}
