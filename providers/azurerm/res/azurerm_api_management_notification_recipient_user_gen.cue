package res

azurerm_api_management_notification_recipient_user: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_api_management_notification_recipient_user")
	close({
		timeouts?: #timeouts

		// The ID of the API Management Service from which to create this Notification Recipient User.
		api_management_id!: string
		id?:                string

		// The Notification Name to be received.
		notification_type!: string

		// The recipient user ID.
		user_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
