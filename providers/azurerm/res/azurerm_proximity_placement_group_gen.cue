package res

azurerm_proximity_placement_group: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_proximity_placement_group")
	close({
		timeouts?: #timeouts

		// The supported sizes of Virtual Machines that can be created in the Proximity Placement Group.
		allowed_vm_sizes?: [...string]
		id?:               string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Proximity Placement Group.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The supported zone of the Proximity Placement Group.
		zone?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
