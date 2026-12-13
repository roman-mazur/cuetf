package data

azurerm_healthcare_medtech_service: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_healthcare_medtech_service")
	close({
		timeouts?: #timeouts

		// The Device Mappings of the Med Tech Service.
		device_mapping_json?: string

		// The Consumer Group of the Event Hub of the Healthcare Med Tech Service.
		eventhub_consumer_group_name?: string

		// The name of the Event Hub of the Healthcare Med Tech Service.
		eventhub_name?: string

		// The namespace name of the Event Hub of the Healthcare Med Tech Service.
		eventhub_namespace_name?: string
		id?:                      string

		// The name of the Healthcare Med Tech Service.
		name!: string
		identity?: [...close({
			identity_ids?: [...string]
			principal_id?: string
			tenant_id?:    string
			type?:         string
		})]

		// The ID of the Healthcare Workspace in which the Healthcare Med Tech Service exists.
		workspace_id!: string
	})

	#timeouts: close({read?: string})
}
