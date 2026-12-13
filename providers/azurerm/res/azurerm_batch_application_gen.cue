package res

azurerm_batch_application: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_batch_application")
	close({
		timeouts?: #timeouts

		// The name of the Batch Account.
		account_name!: string

		// A value indicating whether packages within the application may be overwritten
		// using the same version string.
		allow_updates?: bool

		// The package to use if a client requests the application but does not specify
		// a version. This property can only be set to the name of an existing package.
		default_version?: string

		// The display name for the application.
		display_name?: string
		id?:           string

		// The name of the application. This must be unique within the account.
		name!:                string
		resource_group_name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
