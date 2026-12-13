package data

azurerm_dev_center_gallery: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_dev_center_gallery")
	close({
		timeouts?: #timeouts

		// The ID of the Dev Center.
		dev_center_id!: string
		id?:            string

		// The name of this Dev Center Gallery.
		name!: string

		// The ID of the Shared Gallery connected to the Dev Center Gallery.
		shared_gallery_id?: string
	})

	#timeouts: close({read?: string})
}
