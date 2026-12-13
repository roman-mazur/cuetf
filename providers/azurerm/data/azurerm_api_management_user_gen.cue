package data

azurerm_api_management_user: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_api_management_user")
	close({
		timeouts?:            #timeouts
		api_management_name!: string

		// The Email Address used for this User.
		email?: string

		// The First Name for the User.
		first_name?: string

		// The Last Name for the User.
		last_name?: string
		id?:        string

		// Any notes about this User.
		note?: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The current state of this User, for example `active`, `blocked` or `pending`.
		state?: string

		// The Identifier for the User.
		user_id!: string
	})

	#timeouts: close({read?: string})
}
