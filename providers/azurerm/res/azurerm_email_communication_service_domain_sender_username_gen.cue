package res

azurerm_email_communication_service_domain_sender_username: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_email_communication_service_domain_sender_username")
	close({
		timeouts?: #timeouts

		// The display name for the Email Communication Service Domain Sender Username resource.
		display_name?: string

		// The ID of the Email Communication Service Domain.
		email_service_domain_id!: string
		id?:                      string

		// The name of the Email Communication Service Domain Sender Username resource.
		name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
