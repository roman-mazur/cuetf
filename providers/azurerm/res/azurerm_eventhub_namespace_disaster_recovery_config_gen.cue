package res

azurerm_eventhub_namespace_disaster_recovery_config: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_eventhub_namespace_disaster_recovery_config")
	close({
		timeouts?: #timeouts
		id?:       string

		// The name of the Disaster Recovery Config.
		name!: string

		// The name of the primary EventHub Namespace to replicate.
		namespace_name!: string

		// The ID of the EventHub Namespace to replicate to.
		partner_namespace_id!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
