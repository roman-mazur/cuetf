package data

azurerm_dedicated_host: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_dedicated_host")
	close({
		timeouts?: #timeouts

		// The name of the Dedicated Host Group the Dedicated Host is located in.
		dedicated_host_group_name!: string
		id?:                        string

		// The Azure Region in which the resource exists.
		location?: string

		// The name of the Dedicated Host.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
