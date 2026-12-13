package data

azurerm_servicebus_namespace: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_servicebus_namespace")
	close({
		timeouts?: #timeouts

		// The capacity of the ServiceBus Namespace.
		capacity?: number

		// The primary connection string for the authorization rule `RootManageSharedAccessKey`.
		default_primary_connection_string?: string

		// The primary access key for the authorization rule `RootManageSharedAccessKey`.
		default_primary_key?: string

		// The secondary connection string for the authorization rule `RootManageSharedAccessKey`.
		default_secondary_connection_string?: string

		// The secondary access key for the authorization rule `RootManageSharedAccessKey`.
		default_secondary_key?: string

		// The URL to access the ServiceBus Namespace.
		endpoint?: string
		id?:       string

		// The location of the Resource Group in which the ServiceBus Namespace exists.
		location?: string

		// The name of the ServiceBus Namespace.
		name!: string

		// The messaging partitions of the ServiceBus Namespace.
		premium_messaging_partitions?: number

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The Tier used for the ServiceBus Namespace.
		sku?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
