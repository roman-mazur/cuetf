package data

azurerm_function_app_host_keys: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_function_app_host_keys")
	close({
		timeouts?: #timeouts

		// Function App resource's Blobs Extension system key.
		blobs_extension_key?: string

		// Function App resource's default function key.
		default_function_key?: string

		// Function App resource's Durable Task Extension system key.
		durabletask_extension_key?: string

		// Function App resource's Event Grid Extension Config system key.
		event_grid_extension_config_key?: string
		event_grid_extension_key?:        string

		// The name of the Function App.
		name!: string
		id?:   string

		// Function App resource's secret key.
		primary_key?: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// Function App resource's SignalR Extension system key.
		signalr_extension_key?: string

		// Function App resource's Web PubSub Extension system key.
		webpubsub_extension_key?: string
	})

	#timeouts: close({read?: string})
}
