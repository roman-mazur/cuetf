package res

azurerm_monitor_private_link_scope: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_monitor_private_link_scope")
	close({
		timeouts?: #timeouts
		id?:       string

		// The name of the Azure Monitor Private Link Scope.
		name!:                  string
		ingestion_access_mode?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
		query_access_mode?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
