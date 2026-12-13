package data

azurerm_dedicated_host_group: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_dedicated_host_group")
	close({
		timeouts?: #timeouts

		// Whether Virtual Machines or Virtual Machine Scale Sets be placed
		// automatically on this Dedicated Host Group.
		automatic_placement_enabled?: bool
		id?:                          string

		// The Azure Region in which the resource exists.
		location?: string

		// The name of the Dedicated Host Group.
		name!: string

		// The number of fault domains that the Dedicated Host Group spans.
		platform_fault_domain_count?: number

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// A list of availability zones the resource is deployed to.
		zones?: [...string]
	})

	#timeouts: close({read?: string})
}
