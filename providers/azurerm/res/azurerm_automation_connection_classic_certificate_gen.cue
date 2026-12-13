package res

azurerm_automation_connection_classic_certificate: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_automation_connection_classic_certificate")
	close({
		timeouts?: #timeouts

		// The name of the Automation Account in which the Connection is created.
		automation_account_name!: string

		// The name of the certificate asset.
		certificate_asset_name!: string

		// A description for this Connection.
		description?: string
		id?:          string

		// The name of the Connection.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The ID of subscription.
		subscription_id!: string

		// The name of subscription.
		subscription_name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
