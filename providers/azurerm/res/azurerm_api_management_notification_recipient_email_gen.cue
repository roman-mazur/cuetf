package res

azurerm_api_management_notification_recipient_email: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_api_management_notification_recipient_email")
	close({
		timeouts?: #timeouts

		// The ID of the API Management Service from which to create this Notification Recipient Email.
		api_management_id!: string

		// The recipient email address.
		email!: string
		id?:    string

		// The Notification Name to be received.
		notification_type!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
