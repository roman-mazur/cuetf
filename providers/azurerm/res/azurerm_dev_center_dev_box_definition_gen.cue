package res

azurerm_dev_center_dev_box_definition: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_dev_center_dev_box_definition")
	close({
		timeouts?: #timeouts

		// The ID of the Dev Center.
		dev_center_id!: string

		// Whether the Dev Boxes created with this definition are capable of hibernation.
		hibernate_support_enabled?: bool
		id?:                        string

		// The ID of the Dev Center Gallery Image.
		image_reference_id!: string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of this Dev Center Dev Box Definition.
		name!: string

		// The name of the SKU for the Dev Center Dev Box Definition.
		sku_name!: string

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
