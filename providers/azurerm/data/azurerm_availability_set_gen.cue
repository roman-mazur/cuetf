package data

azurerm_availability_set: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_availability_set")
	close({
		timeouts?: #timeouts
		id?:       string

		// The Azure Region in which the resource exists.
		location?: string

		// Whether the Availability Set is managed.
		managed?: bool

		// The name of the Availability Set.
		name!: string

		// The number of fault domains that are used.
		platform_fault_domain_count?: number

		// The number of update domains that are used.
		platform_update_domain_count?: number

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
