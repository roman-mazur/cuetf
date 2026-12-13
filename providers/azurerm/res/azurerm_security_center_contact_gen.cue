package res

azurerm_security_center_contact: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_security_center_contact")
	close({
		timeouts?: #timeouts

		// Whether to send security alerts notifications to the security contact.
		alert_notifications!: bool

		// Whether to send security alerts notifications to subscription admins.
		alerts_to_admins!: bool

		// The email of the Security Center Contact.
		email!: string
		id?:    string

		// The name of the Security Center Contact.
		name!: string

		// The phone number of the Security Center Contact.
		phone?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
