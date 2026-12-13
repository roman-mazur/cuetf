package data

azurerm_digital_twins_instance: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_digital_twins_instance")
	close({
		timeouts?: #timeouts

		// The API endpoint to work with this Digital Twins instance.
		host_name?: string
		id?:        string

		// The Azure Region in which the resource exists.
		location?: string

		// The name of this Digital Twins instance.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
