package res

azurerm_advanced_threat_protection: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_advanced_threat_protection")
	close({
		timeouts?: #timeouts

		// Whether Advanced Threat Protection should be enabled on this resource.
		enabled!: bool
		id?:      string

		// The ID of the Azure Resource which to enable Advanced Threat Protection on.
		target_resource_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
