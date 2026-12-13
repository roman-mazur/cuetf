package res

azurerm_automation_connection_service_principal: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_automation_connection_service_principal")
	close({
		timeouts?: #timeouts

		// The (Client) ID of the Service Principal.
		application_id!: string

		// The name of the Automation Account in which the Connection is created.
		automation_account_name!: string

		// The thumbprint of the Service Principal Certificate.
		certificate_thumbprint!: string

		// A description for this Connection.
		description?: string
		id?:          string

		// The name of the Connection.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The subscription GUID.
		subscription_id!: string

		// The ID of the Tenant the Service Principal is assigned in.
		tenant_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
