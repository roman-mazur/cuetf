package data

azurerm_network_security_perimeter_profile: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_network_security_perimeter_profile")
	close({
		timeouts?: #timeouts
		id?:       string

		// The name of this Network Security Perimeter Profile.
		name!: string

		// The ID of the Network Security Perimeter.
		network_security_perimeter_id!: string
	})

	#timeouts: close({read?: string})
}
