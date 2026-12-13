package res

azurerm_portal_dashboard: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_portal_dashboard")
	close({
		timeouts?: #timeouts

		// JSON data representing dashboard body. See above for details on how to obtain
		// this from the Portal.
		dashboard_properties!: string
		id?:                   string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Shared Dashboard.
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
