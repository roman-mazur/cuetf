package res

azurerm_eventgrid_partner_registration: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_eventgrid_partner_registration")
	close({
		timeouts?: #timeouts
		id?:       string

		// The name which should be used for this EventGrid Partner Registration.
		name!: string

		// The immutable ID of the corresponding partner registration.
		partner_registration_id?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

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
