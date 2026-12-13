package res

azurerm_api_management_user: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_api_management_user")
	close({
		timeouts?:            #timeouts
		api_management_name!: string

		// The kind of confirmation email which will be sent to this user.
		confirmation?: string

		// The email address associated with this user.
		email!: string

		// The first name for this user.
		first_name!: string

		// The last name for this user.
		last_name!: string
		id?:        string

		// A note about this user.
		note?: string

		// The password associated with this user.
		password?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The state of this user.
		state?: string

		// The Identifier for this User, which must be unique within the API Management Service.
		user_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
