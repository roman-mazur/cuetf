package res

azurerm_managed_application_definition: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_managed_application_definition")
	close({
		authorization?:        matchN(1, [#authorization, [...#authorization]])
		timeouts?:             #timeouts
		create_ui_definition?: string

		// The Azure Region in which to provision the resource.
		location!:    string
		description?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string
		display_name!:        string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
		id?:               string
		lock_level!:       string
		main_template?:    string
		name!:             string
		package_enabled?:  bool
		package_file_uri?: string
	})

	#authorization: close({
		role_definition_id!:   string
		service_principal_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
