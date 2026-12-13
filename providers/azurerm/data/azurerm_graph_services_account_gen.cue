package data

azurerm_graph_services_account: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_graph_services_account")
	close({
		timeouts?: #timeouts

		// The application ID associated with the Graph Services Account.
		application_id?: string

		// The billing plan ID for the Graph Services Account.
		billing_plan_id?: string
		id?:              string

		// The name of the Graph Services Account.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
