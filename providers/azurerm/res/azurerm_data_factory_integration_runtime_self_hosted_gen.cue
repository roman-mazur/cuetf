package res

azurerm_data_factory_integration_runtime_self_hosted: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_data_factory_integration_runtime_self_hosted")
	close({
		rbac_authorization?: matchN(1, [#rbac_authorization, [...#rbac_authorization]])
		timeouts?:           #timeouts

		// The Data Factory ID in which to associate the Linked Service with.
		data_factory_id!: string

		// Integration runtime description.
		description?: string
		id?:          string

		// The name which should be used for this Data Factory.
		name!: string

		// The primary integration runtime authentication key.
		primary_authorization_key?: string

		// The secondary integration runtime authentication key.
		secondary_authorization_key?: string

		// Whether to enable interactive authoring function when your self-hosted
		// integration runtime is unable to establish a connection with Azure Relay.
		self_contained_interactive_authoring_enabled?: bool
	})

	#rbac_authorization: close({
		// The resource identifier of the integration runtime to be shared.
		resource_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
