package data

azurerm_iothub_shared_access_policy: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_iothub_shared_access_policy")
	close({
		timeouts?: #timeouts
		id?:       string

		// The name of the IoTHub to which this Shared Access Policy belongs.
		iothub_name!: string

		// The name of the IotHub Shared Access Policy resource.
		name!: string

		// The primary connection string of the Shared Access Policy.
		primary_connection_string?: string

		// The primary key used to create the authentication token.
		primary_key?: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The secondary connection string of the Shared Access Policy.
		secondary_connection_string?: string

		// The secondary key used to create the authentication token.
		secondary_key?: string
	})

	#timeouts: close({read?: string})
}
