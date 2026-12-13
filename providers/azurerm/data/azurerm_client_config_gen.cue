package data

azurerm_client_config: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_client_config")
	close({
		timeouts?: #timeouts

		// The Azure Client ID (Application Object ID).
		client_id?: string
		id?:        string

		// The Azure Object ID.
		object_id?: string

		// The Azure Subscription ID.
		subscription_id?: string

		// The Azure Tenant ID.
		tenant_id?: string
	})

	#timeouts: close({read?: string})
}
