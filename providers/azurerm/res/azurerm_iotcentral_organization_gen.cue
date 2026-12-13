package res

azurerm_iotcentral_organization: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_iotcentral_organization")
	close({
		timeouts?: #timeouts

		// Custom `display_name` for the organization.
		display_name!: string
		id?:           string

		// The application `id`.
		iotcentral_application_id!: string

		// The ID of the organization.
		organization_id!: string

		// The `organization_id` of the parent organization.
		parent_organization_id?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
