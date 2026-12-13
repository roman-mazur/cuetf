package res

azurerm_iothub_dps_shared_access_policy: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_iothub_dps_shared_access_policy")
	close({
		timeouts?: #timeouts

		// Adds `EnrollmentRead` permission to this Shared Access Account. It allows
		// read access to enrollment data.
		enrollment_read?: bool

		// Adds `EnrollmentWrite` permission to this Shared Access Account. It allows
		// write access to enrollment data.
		enrollment_write?: bool
		id?:               string

		// The name of the IoT Hub Device Provisioning service to which this Shared Access Policy belongs.
		iothub_dps_name!: string

		// The name of the IotHub Shared Access Policy resource.
		name!: string

		// The primary connection string of the Shared Access Policy.
		primary_connection_string?: string

		// The primary key used to create the authentication token.
		primary_key?: string

		// Adds `RegistrationStatusRead` permission to this Shared Access Account. It
		// allows read access to device registrations.
		registration_read?: bool

		// Adds `RegistrationStatusWrite` permission to this Shared Access Account. It
		// allows write access to device registrations.
		registration_write?: bool

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The secondary connection string of the Shared Access Policy.
		secondary_connection_string?: string

		// The secondary key used to create the authentication token.
		secondary_key?: string

		// Adds `ServiceConfig` permission to this Shared Access Account. It allows
		// configuration of the Device Provisioning Service.
		service_config?: bool
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
