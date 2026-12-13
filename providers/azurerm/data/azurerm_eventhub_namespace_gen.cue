package data

azurerm_eventhub_namespace: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_eventhub_namespace")
	close({
		timeouts?: #timeouts

		// Whether Auto Inflate is enabled for the EventHub Namespace.
		auto_inflate_enabled?: bool

		// The Capacity / Throughput Units for a `Standard` SKU namespace.
		capacity?: number

		// The ID of the EventHub Dedicated Cluster where this Namespace exists.
		dedicated_cluster_id?: string

		// The primary connection string for the authorization rule `RootManageSharedAccessKey`.
		default_primary_connection_string?: string

		// The alias of the primary connection string for the authorization rule
		// `RootManageSharedAccessKey`.
		default_primary_connection_string_alias?: string

		// The primary access key for the authorization rule `RootManageSharedAccessKey`.
		default_primary_key?: string

		// The secondary connection string for the authorization rule `RootManageSharedAccessKey`.
		default_secondary_connection_string?: string

		// The alias of the secondary connection string for the authorization rule
		// `RootManageSharedAccessKey`.
		default_secondary_connection_string_alias?: string

		// The secondary access key for the authorization rule `RootManageSharedAccessKey`.
		default_secondary_key?: string
		id?:                    string

		// The Azure Region in which the resource exists.
		location?:      string
		kafka_enabled?: bool

		// The maximum number of throughput units when Auto Inflate is Enabled.
		maximum_throughput_units?: number

		// The name of the EventHub Namespace.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// Which tier to use.
		sku?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
