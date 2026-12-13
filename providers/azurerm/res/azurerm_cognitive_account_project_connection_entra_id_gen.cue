package res

azurerm_cognitive_account_project_connection_entra_id: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_cognitive_account_project_connection_entra_id")
	close({
		timeouts?: #timeouts

		// The authentication type of the connection.
		authentication_type?: string

		// The category of the connection.
		category!: string

		// The ID of the Cognitive Account Project.
		cognitive_account_project_id!: string
		id?:                           string

		// A mapping of metadata key-value pairs for the connection.
		metadata?: [string]: string

		// The name of the Cognitive Services Account Project Connection.
		name!: string

		// The target endpoint or resource for the connection.
		target!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
