package data

azurerm_communication_service: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_communication_service")
	close({
		timeouts?: #timeouts

		// The location where the Communication Service stores its data at rest.
		data_location?: string

		// The hostname of the Communication Service.
		hostname?: string
		id?:       string

		// The immutable resource ID of the Communication Service.
		immutable_resource_id?: string

		// The name of this Communication Service.
		name!: string

		// The primary connection string of the Communication Service.
		primary_connection_string?: string

		// The primary key of the Communication Service.
		primary_key?: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The secondary connection string of the Communication Service.
		secondary_connection_string?: string

		// The secondary key of the Communication Service.
		secondary_key?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
