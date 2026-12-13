package res

azurerm_api_management_authorization_server: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_api_management_authorization_server")
	close({
		timeouts?:             #timeouts
		token_body_parameter?: matchN(1, [#token_body_parameter, [...#token_body_parameter]])
		api_management_name!:  string

		// The OAuth Authorization Endpoint.
		authorization_endpoint!: string

		// The HTTP Verbs supported by the Authorization Endpoint.
		authorization_methods!: [...string]

		// The mechanism by which Access Tokens are passed to the API.
		bearer_token_sending_methods?: [...string]

		// The Authentication Methods supported by the Token endpoint of this Authorization Server.
		client_authentication_method?: [...string]

		// The Client/App ID registered with this Authorization Server.
		client_id!: string

		// The URI of page where Client/App Registration is performed for this Authorization Server.
		client_registration_endpoint!: string

		// The Client/App Secret registered with this Authorization Server.
		client_secret?: string

		// The Default Scope used when requesting an Access Token, specified as a string
		// containing space-delimited values.
		default_scope?: string

		// A description of the Authorization Server, which may contain HTML formatting tags.
		description?: string

		// The user-friendly name of this Authorization Server.
		display_name!: string

		// Form of Authorization Grants required when requesting an Access Token.
		grant_types!: [...string]

		// The name of this Authorization Server.
		name!: string
		id?:   string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The password associated with the Resource Owner.
		resource_owner_password?: string

		// The username associated with the Resource Owner.
		resource_owner_username?: string

		// Whether this Authorization Server supports State. If this is set to `true`
		// the client may use the state parameter to raise protocol security.
		support_state?: bool

		// The OAuth Token Endpoint.
		token_endpoint?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	#token_body_parameter: close({
		// The Name of the Parameter.
		name!: string

		// The Value of the Parameter.
		value!: string
	})
}
