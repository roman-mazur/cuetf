package res

azurerm_monitor_private_link_scoped_service: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_monitor_private_link_scoped_service")
	close({
		timeouts?: #timeouts
		id?:       string

		// The ID of the linked resource.
		linked_resource_id!: string

		// The name of the Azure Monitor Private Link Scoped Service.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The name of the Azure Monitor Private Link Scope.
		scope_name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
