package res

azurerm_network_security_perimeter_association: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_network_security_perimeter_association")
	close({
		timeouts?: #timeouts

		// Access mode for the associated resource on the Network Security Perimeter.
		access_mode!: string
		id?:          string

		// The name which should be used for this Network Security Perimeter Association.
		name!: string

		// The ID of the Network Security Perimeter Profile.
		network_security_perimeter_profile_id!: string

		// The ID of the associated resource.
		resource_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
