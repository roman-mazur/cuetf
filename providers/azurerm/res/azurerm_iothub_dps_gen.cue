package res

import "list"

azurerm_iothub_dps: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_iothub_dps")
	close({
		ip_filter_rule?: matchN(1, [#ip_filter_rule, [...#ip_filter_rule]])
		linked_hub?:     matchN(1, [#linked_hub, [...#linked_hub]])
		sku!:            matchN(1, [#sku, list.MaxItems(1) & list.MinItems(1) & [...#sku]])
		timeouts?:       #timeouts

		// The allocation policy of the IoT Device Provisioning Service (`Hashed`,
		// `GeoLatency` or `Static`).
		allocation_policy?: string

		// Whether the IoT Device Provisioning Service has data residency enabled,
		// removing the cross geo-pair disaster recovery.
		data_residency_enabled?: bool

		// The device endpoint of the IoT Device Provisioning Service.
		device_provisioning_host_name?: string
		id?:                            string

		// The unique identifier of the IoT Device Provisioning Service.
		id_scope?: string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Iot Device Provisioning Service resource.
		name!: string

		// Whether requests from Public Network are allowed.
		public_network_access_enabled?: bool

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The service endpoint of the IoT Device Provisioning Service.
		service_operations_host_name?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#ip_filter_rule: close({
		// The desired action for requests captured by this rule.
		action!: string

		// The IP address range in CIDR notation for the rule.
		ip_mask!: string

		// The name of the filter.
		name!: string

		// Target for requests captured by this rule.
		target?: string
	})

	#linked_hub: close({
		// The weight applied to the IoT Hub.
		allocation_weight?: number

		// Whether to apply allocation policies to the IoT Hub.
		apply_allocation_policy?: bool

		// The connection string to connect to the IoT Hub.
		connection_string!: string

		// The IoT Hub hostname.
		hostname?: string

		// The location of the IoT hub.
		location!: string
	})

	#sku: close({
		// The number of provisioned IoT Device Provisioning Service units.
		capacity!: number

		// The name of the SKU. Currently can only be set to `S1`.
		name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
