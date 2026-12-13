package res

azurerm_availability_set: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_availability_set")
	close({
		timeouts?: #timeouts
		id?:       string

		// The Azure Region in which to provision the resource.
		location!: string

		// Whether the Availability Set is managed.
		managed?: bool

		// The name of the Availability Set.
		name!: string

		// The number of fault domains that are used.
		platform_fault_domain_count?: number

		// The number of update domains that are used.
		platform_update_domain_count?: number

		// The ID of the Proximity Placement Group to which this Virtual Machine should be assigned.
		proximity_placement_group_id?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
