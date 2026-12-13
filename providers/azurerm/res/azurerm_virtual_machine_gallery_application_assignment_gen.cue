package res

azurerm_virtual_machine_gallery_application_assignment: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_virtual_machine_gallery_application_assignment")
	close({
		timeouts?: #timeouts

		// The URI to an Azure Blob that will replace the default configuration for the package if provided.
		configuration_blob_uri?: string

		// The ID of the Gallery Application Version.
		gallery_application_version_id!: string
		id?:                             string

		// The order in which the packages have to be installed.
		order?: number

		// A passthrough value for more generic context. This field can be any valid `string` value.
		tag?: string

		// The ID of the Virtual Machine.
		virtual_machine_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
