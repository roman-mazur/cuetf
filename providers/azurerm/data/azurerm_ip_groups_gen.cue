package data

azurerm_ip_groups: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_ip_groups")
	close({
		timeouts?: #timeouts
		id?:       string

		// A list of IP Group IDs.
		ids?: [...string]

		// The Azure Region in which the resource exists.
		location?: string

		// A substring to match some number of IP Groups.
		name!: string

		// A list of IP Group Names.
		names?: [...string]

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
