package res

azurerm_data_factory_credential_user_managed_identity: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_data_factory_credential_user_managed_identity")
	close({
		timeouts?: #timeouts

		// List of tags that can be used for describing the Data Factory Credential.
		annotations?: [...string]

		// The Data Factory ID in which to associate the Credential with.
		data_factory_id!: string

		// The description for the Data Factory Credential.
		description?: string
		id?:          string

		// The Resource ID of an existing User Assigned Managed Identity. This can be
		// changed without recreating the resource.
		identity_id!: string

		// The name of the Credential.
		name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
