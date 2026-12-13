package data

azurerm_eventgrid_partner_registration: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_eventgrid_partner_registration")
	close({
		timeouts?: #timeouts
		id?:       string

		// The name of the EventGrid Partner Registration resource.
		name!: string

		// The immutable ID of the corresponding partner registration.
		partner_registration_id?: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
