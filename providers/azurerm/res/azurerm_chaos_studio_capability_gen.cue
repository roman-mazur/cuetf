package res

azurerm_chaos_studio_capability: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_chaos_studio_capability")
	close({
		timeouts?: #timeouts

		// The capability that should be applied to the Chaos Studio Target. For
		// supported values see this Chaos Studio [Fault
		// Library](https://learn.microsoft.com/azure/chaos-studio/chaos-studio-fault-library).
		capability_type!: string

		// The Chaos Studio Target that the capability should be applied to.
		chaos_studio_target_id!: string
		id?:                     string

		// The Unique Resource Name of the Capability.
		urn?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
