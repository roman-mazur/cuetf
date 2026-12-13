package res

azurerm_graph_services_account: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_graph_services_account")
	close({
		timeouts?: #timeouts

		// Customer owned application ID.
		application_id!: string

		// Billing Plan ID.
		billing_plan_id?: string
		id?:              string

		// The name of this Account.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
