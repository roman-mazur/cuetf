package res

azurerm_data_factory_customer_managed_key: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_data_factory_customer_managed_key")
	close({
		timeouts?: #timeouts

		// The ID the of the Customer Managed Key to associate with the Data Factory.
		customer_managed_key_id!: string

		// The ID of the Data Factory Resource the Customer Managed Key will be associated with.
		data_factory_id!: string
		id?:              string

		// The User Assigned Identity ID that will be used to access Key Vaults that
		// contain the encryption keys.
		user_assigned_identity_id?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
