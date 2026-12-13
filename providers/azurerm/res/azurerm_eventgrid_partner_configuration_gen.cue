package res

azurerm_eventgrid_partner_configuration: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_eventgrid_partner_configuration")
	close({
		partner_authorization?: matchN(1, [#partner_authorization, [...#partner_authorization]])
		timeouts?:              #timeouts

		// Time used to validate the authorization expiration time for each authorized partner.
		default_maximum_expiration_time_in_days?: number
		id?:                                      string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#partner_authorization: close({
		// Expiration time of the partner authorization.
		authorization_expiration_time_in_utc?: string

		// The name of a verified partner.
		partner_name?: string

		// The immutable ID of the corresponding partner registration.
		partner_registration_id?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
