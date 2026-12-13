package data

azurerm_notification_hub_namespace: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_notification_hub_namespace")
	close({
		timeouts?: #timeouts

		// Whether this Notification Hub Namespace is enabled.
		enabled?: bool
		id?:      string

		// The Azure Region in which the resource exists.
		location?: string

		// The Name of the Notification Hub Namespace.
		name!: string

		// The Type of Namespace, such as `Messaging` or `NotificationHub`.
		namespace_type?: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
		servicebus_endpoint?: string
		sku?:                 [...close({name?: string})]
	})

	#timeouts: close({read?: string})
}
