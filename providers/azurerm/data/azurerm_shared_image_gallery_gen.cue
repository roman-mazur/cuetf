package data

azurerm_shared_image_gallery: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_shared_image_gallery")
	close({
		timeouts?: #timeouts

		// A description for the Shared Image Gallery.
		description?: string
		id?:          string

		// A list of Shared Image names within this Shared Image Gallery.
		image_names?: [...string]

		// The Azure Region in which the resource exists.
		location?: string

		// The name of the Shared Image Gallery.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// The unique name assigned to the Shared Image Gallery.
		unique_name?: string
	})

	#timeouts: close({read?: string})
}
