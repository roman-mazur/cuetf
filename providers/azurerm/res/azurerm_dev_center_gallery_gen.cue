package res

azurerm_dev_center_gallery: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_dev_center_gallery")
	close({
		timeouts?: #timeouts

		// The ID of the Dev Center within which this Dev Center Gallery should exist.
		dev_center_id!: string
		id?:            string

		// The name of this Dev Center Gallery.
		name!: string

		// The ID of the Shared Gallery which should be connected to the Dev Center Gallery.
		shared_gallery_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
