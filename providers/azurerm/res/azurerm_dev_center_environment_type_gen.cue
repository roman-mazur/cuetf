package res

azurerm_dev_center_environment_type: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_dev_center_environment_type")
	close({
		timeouts?: #timeouts

		// The ID of the Dev Center.
		dev_center_id!: string
		id?:            string

		// The name of this Dev Center Environment Type.
		name!: string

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
