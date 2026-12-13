package data

azurerm_role_definition: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_role_definition")
	close({
		timeouts?: #timeouts

		// One or more assignable scopes for this Role Definition, such as
		// `/subscriptions/0b1f6471-1bf0-4dda-aec3-111122223333`,
		// `/subscriptions/0b1f6471-1bf0-4dda-aec3-111122223333/resourceGroups/myGroup`,
		// or
		// `/subscriptions/0b1f6471-1bf0-4dda-aec3-111122223333/resourceGroups/myGroup/providers/Microsoft.Compute/virtualMachines/myVM`.
		assignable_scopes?: [...string]

		// The Description of the built-in Role.
		description?: string
		id?:          string

		// The Name of either a built-in or custom Role Definition.
		name?: string

		// The ID of the Role Definition as a UUID/GUID.
		role_definition_id?: string
		permissions?: [...close({
			actions?:           [...string]
			condition?:         string
			condition_version?: string
			data_actions?:      [...string]
			not_actions?:       [...string]
			not_data_actions?:  [...string]
		})]

		// The Azure Resource Manager ID for the resource.
		role_definition_resource_id?: string

		// The Scope at which the Custom Role Definition exists.
		scope?: string

		// The Type of the Role.
		type?: string
	})

	#timeouts: close({read?: string})
}
