package res

azurerm_notification_hub_namespace: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_notification_hub_namespace")
	close({
		timeouts?: #timeouts

		// Whether this Notification Hub Namespace is enabled.
		enabled?: bool
		id?:      string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name to use for this Notification Hub Namespace.
		name!: string

		// The Type of Namespace.
		namespace_type!: string

		// The allowed Replication Region for the Notification Hub Namespace.
		replication_region?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The ServiceBus Endpoint for this Notification Hub Namespace.
		servicebus_endpoint?: string

		// The name of the SKU to use for this Notification Hub Namespace.
		sku_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// Whether Zone Redundancy is Enabled for the Notification Hub Namespace.
		zone_redundancy_enabled?: bool
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
