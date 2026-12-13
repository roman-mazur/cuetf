package data

azurerm_netapp_pool: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_netapp_pool")
	close({
		timeouts?: #timeouts

		// The name of the NetApp account where the NetApp pool exists.
		account_name!: string

		// Whether the NetApp Pool can hold cool access enabled volumes.
		cool_access_enabled?: bool

		// The custom throughput for the pool in MiB/s.
		custom_throughput_mibps?: number

		// The encryption type of the pool.
		encryption_type?: string
		id?:              string

		// The Azure Region in which the resource exists.
		location?: string

		// The name of the NetApp Pool.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The service level of the file system.
		service_level?: string

		// Provisioned size of the pool in TB.
		size_in_tb?: number
	})

	#timeouts: close({read?: string})
}
