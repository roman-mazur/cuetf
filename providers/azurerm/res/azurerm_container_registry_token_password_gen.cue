package res

import "list"

azurerm_container_registry_token_password: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_container_registry_token_password")
	close({
		password1!: matchN(1, [#password1, list.MaxItems(1) & list.MinItems(1) & [...#password1]])
		password2?: matchN(1, [#password2, list.MaxItems(1) & [...#password2]])
		timeouts?:  #timeouts

		// The ID of the Container Registry Token that this Container Registry Token Password resides in.
		container_registry_token_id!: string
		id?:                          string
	})

	#password1: close({
		// The expiration date of the password in RFC3339 format. If not specified, the
		// password never expires.
		expiry?: string

		// The value of the password.
		value?: string
	})

	#password2: close({
		// The expiration date of the password in RFC3339 format. If not specified, the
		// password never expires.
		expiry?: string

		// The value of the password.
		value?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
