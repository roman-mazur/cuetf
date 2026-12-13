package data

azurerm_iothub_dps: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_iothub_dps")
	close({
		timeouts?: #timeouts

		// The allocation policy of the IoT Device Provisioning Service.
		allocation_policy?: string

		// The device endpoint of the IoT Device Provisioning Service.
		device_provisioning_host_name?: string
		id?:                            string

		// The unique identifier of the IoT Device Provisioning Service.
		id_scope?: string

		// The Azure Region in which the resource exists.
		location?: string

		// The name of the Iot Device Provisioning Service resource.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The service endpoint of the IoT Device Provisioning Service.
		service_operations_host_name?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
