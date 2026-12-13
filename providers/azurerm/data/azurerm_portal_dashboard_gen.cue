package data

azurerm_portal_dashboard: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_portal_dashboard")
	close({
		timeouts?: #timeouts

		// JSON data representing dashboard body.
		dashboard_properties?: string

		// The display name of the shared Azure Portal Dashboard.
		display_name?: string
		id?:           string

		// The Azure Region in which the resource exists.
		location?: string

		// The name of the shared Azure Portal Dashboard.
		name?: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
