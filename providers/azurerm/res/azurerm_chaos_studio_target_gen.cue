package res

azurerm_chaos_studio_target: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_chaos_studio_target")
	close({
		timeouts?: #timeouts
		id?:       string

		// The Azure Region in which to provision the resource.
		location!: string

		// The Target Resource ID within which this Chaos Studio Target should exist.
		target_resource_id!: string

		// The name of the Chaos Studio Target. This has the format of
		// [publisher]-[targetType] e.g. `Microsoft-StorageAccount`. For supported
		// values see this Target Type column in [this
		// table](https://learn.microsoft.com/azure/chaos-studio/chaos-studio-fault-providers).
		target_type!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
