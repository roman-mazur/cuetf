package res

azurerm_automation_connection_certificate: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_automation_connection_certificate")
	close({
		timeouts?: #timeouts

		// The name of the Automation Account in which the Connection is created.
		automation_account_name!: string

		// The name of the Automation Certificate.
		automation_certificate_name!: string

		// A description for this Connection.
		description?: string
		id?:          string

		// The name of the Connection.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The ID of subscription where the Automation Certificate exists.
		subscription_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
