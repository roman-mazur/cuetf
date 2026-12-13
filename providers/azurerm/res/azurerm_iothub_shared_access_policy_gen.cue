package res

azurerm_iothub_shared_access_policy: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_iothub_shared_access_policy")
	close({
		timeouts?: #timeouts

		// Adds `DeviceConnect` permission to this Shared Access Account. It allows
		// sending and receiving on the device-side endpoints.
		device_connect?: bool
		id?:             string

		// The name of the IoTHub to which this Shared Access Policy belongs.
		iothub_name!: string

		// The name of the IotHub Shared Access Policy resource.
		name!: string

		// The primary connection string of the Shared Access Policy.
		primary_connection_string?: string

		// The primary key used to create the authentication token.
		primary_key?: string

		// Adds `RegistryRead` permission to this Shared Access Account. It allows read
		// access to the identity registry.
		registry_read?: bool

		// Adds `RegistryWrite` permission to this Shared Access Account. It allows
		// write access to the identity registry.
		registry_write?: bool

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The secondary connection string of the Shared Access Policy.
		secondary_connection_string?: string

		// The secondary key used to create the authentication token.
		secondary_key?: string

		// Adds `ServiceConnect` permission to this Shared Access Account. It allows
		// sending and receiving on the cloud-side endpoints.
		service_connect?: bool
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
