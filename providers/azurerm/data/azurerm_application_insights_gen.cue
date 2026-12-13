package data

azurerm_application_insights: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_application_insights")
	close({
		timeouts?: #timeouts

		// The App ID associated with this Application Insights component.
		app_id?: string

		// The type of the component.
		application_type?: string

		// The connection string of the Application Insights component.
		connection_string?: string
		id?:                string

		// The instrumentation key of the Application Insights component.
		instrumentation_key?: string

		// The Azure location where the component exists.
		location?: string

		// The name of the Application Insights component.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The retention period in days.
		retention_in_days?: number

		// Tags applied to the component.
		tags?: [string]: string

		// The ID of the associated Log Analytics Workspace.
		workspace_id?: string
	})

	#timeouts: close({read?: string})
}
