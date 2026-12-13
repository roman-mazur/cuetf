package res

import "list"

azurerm_api_management_workspace_named_value: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_api_management_workspace_named_value")
	close({
		timeouts?:             #timeouts
		value_from_key_vault?: matchN(1, [#value_from_key_vault, list.MaxItems(1) & [...#value_from_key_vault]])

		// The ID of the API Management Workspace.
		api_management_workspace_id!: string

		// The display name of this API Management Workspace Named Value.
		display_name!: string
		id?:           string

		// The name of the API Management Workspace Named Value.
		name!: string

		// Whether the API Management Workspace Named Value is secret.
		secret?: bool

		// A list of tags to be applied to the API Management Workspace Named Value.
		tags?: [...string]

		// The value of this API Management Workspace Named Value.
		value?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	#value_from_key_vault: close({
		// The client ID of the User Assigned Identity, for the API Management Service,
		// which will be used to access the Key Vault Secret. The System Assigned
		// Identity will be used if not specified.
		identity_client_id?: string

		// The resource ID of the Key Vault Secret.
		secret_id!: string
	})
}
