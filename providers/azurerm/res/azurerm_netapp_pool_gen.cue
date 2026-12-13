package res

azurerm_netapp_pool: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_netapp_pool")
	close({
		timeouts?: #timeouts

		// The name of the NetApp account in which the NetApp Pool should be created.
		account_name!: string

		// Whether the NetApp Pool can hold cool access enabled volumes.
		cool_access_enabled?: bool

		// The custom throughput for the pool in MiB/s. Minimum value is `128`. This
		// field can only be set when `service_level` is set to `Flexible` and
		// `qos_type` is set to `Manual`.
		custom_throughput_mibps?: number

		// The encryption type of the pool.
		encryption_type?: string
		id?:              string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the NetApp Pool.
		name!: string

		// QoS Type of the pool.
		qos_type?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The service level of the file system.
		service_level!: string

		// Provisioned size of the pool in TB.
		size_in_tb!: number

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
