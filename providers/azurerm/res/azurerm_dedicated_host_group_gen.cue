package res

azurerm_dedicated_host_group: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_dedicated_host_group")
	close({
		timeouts?: #timeouts

		// Whether Virtual Machines or Virtual Machine Scale Sets are placed
		// automatically on this Dedicated Host Group.
		automatic_placement_enabled?: bool
		id?:                          string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Dedicated Host Group.
		name!: string

		// The number of fault domains that the Dedicated Host Group spans.
		platform_fault_domain_count!: number

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The availability zone to deploy to.
		zone?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
