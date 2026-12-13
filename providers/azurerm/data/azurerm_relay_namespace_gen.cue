package data

azurerm_relay_namespace: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_relay_namespace")
	close({
		timeouts?: #timeouts
		id?:       string

		// The Azure Region in which the resource exists.
		location?: string

		// The Identifier for Azure Insights metrics.
		metric_id?: string

		// The name of this Relay Namespace.
		name!: string

		// The primary connection string for the authorization rule `RootManageSharedAccessKey`.
		primary_connection_string?: string

		// The primary access key for the authorization rule `RootManageSharedAccessKey`.
		primary_key?: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The secondary connection string for the authorization rule `RootManageSharedAccessKey`.
		secondary_connection_string?: string

		// The secondary access key for the authorization rule `RootManageSharedAccessKey`.
		secondary_key?: string

		// The name of the SKU used by this Relay Namespace.
		sku_name?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
