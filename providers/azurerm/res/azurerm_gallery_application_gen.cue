package res

azurerm_gallery_application: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_gallery_application")
	close({
		timeouts?: #timeouts

		// A description of the Gallery Application.
		description?: string

		// The end of life date in RFC3339 format of the Gallery Application.
		end_of_life_date?: string

		// The End User Licence Agreement of the Gallery Application.
		eula?: string

		// The ID of the Shared Image Gallery.
		gallery_id!: string
		id?:         string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Gallery Application.
		name!: string

		// The URI containing the Privacy Statement associated with the Gallery Application.
		privacy_statement_uri?: string

		// The URI containing the Release Notes associated with the Gallery Application.
		release_note_uri?: string

		// The type of the Operating System supported for the Gallery Application.
		supported_os_type!: string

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
