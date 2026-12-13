package res

import "list"

azurerm_api_management_named_value: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_api_management_named_value")
	close({
		timeouts?:             #timeouts
		value_from_key_vault?: matchN(1, [#value_from_key_vault, list.MaxItems(1) & [...#value_from_key_vault]])
		api_management_name!:  string

		// The display name of this API Management Named Value.
		display_name!: string

		// The name of the API Management Named Value.
		name!: string
		id?:   string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// Whether the API Management Named Value is secret.
		secret?: bool

		// A list of tags to be applied to the API Management Named Value.
		tags?: [...string]

		// The value of this API Management Named Value.
		value?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	#value_from_key_vault: close({
		// The client ID of User Assigned Identity, for the API Management Service,
		// which will be used to access the Key Vault Secret. The System Assigned
		// Identity will be used in absence.
		identity_client_id?: string

		// The resource ID of the Key Vault Secret.
		secret_id!: string
	})
}
