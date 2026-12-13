package res

azurerm_role_definition: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_role_definition")
	close({
		permissions?: matchN(1, [#permissions, [...#permissions]])
		timeouts?:    #timeouts

		// One or more assignable scopes for this Role Definition, such as
		// `/subscriptions/0b1f6471-1bf0-4dda-aec3-111122223333`,
		// `/subscriptions/0b1f6471-1bf0-4dda-aec3-111122223333/resourceGroups/myGroup`,
		// `/providers/Microsoft.Management/managementGroups/0b1f6471-1bf0-4dda-aec3-111122223333`,
		// or
		// `/subscriptions/0b1f6471-1bf0-4dda-aec3-111122223333/resourceGroups/myGroup/providers/Microsoft.Compute/virtualMachines/myVM`.
		assignable_scopes?: [...string]

		// A description of the Role Definition.
		description?: string
		id?:          string

		// The name of the Role Definition.
		name!: string

		// A unique UUID/GUID which identifies this role - one will be generated if not specified.
		role_definition_id?: string

		// The Azure Resource Manager ID for the resource.
		role_definition_resource_id?: string

		// The scope at which the Role Definition applies to, such as
		// `/subscriptions/0b1f6471-1bf0-4dda-aec3-111122223333`,
		// `/subscriptions/0b1f6471-1bf0-4dda-aec3-111122223333/resourceGroups/myGroup`,
		// `/providers/Microsoft.Management/managementGroups/0b1f6471-1bf0-4dda-aec3-111122223333`,
		// or
		// `/subscriptions/0b1f6471-1bf0-4dda-aec3-111122223333/resourceGroups/myGroup/providers/Microsoft.Compute/virtualMachines/myVM`.
		// It is recommended to use the first entry of the `assignable_scopes`.
		scope!: string
	})

	#permissions: close({
		// One or more Allowed Actions, such as `*`,
		// `Microsoft.Resources/subscriptions/resourceGroups/read`. See ['Azure
		// Resource Manager Resource Provider
		// operations'](https://learn.microsoft.com/azure/role-based-access-control/resource-provider-operations)
		// for details.
		actions?: [...string]

		// One or more Allowed Data Actions, such as `*`,
		// `Microsoft.Storage/storageAccounts/blobServices/containers/blobs/read`. See
		// ['Azure Resource Manager Resource Provider
		// operations'](https://learn.microsoft.com/azure/role-based-access-control/resource-provider-operations)
		// for details.
		data_actions?: [...string]

		// One or more Disallowed Actions, such as `*`,
		// `Microsoft.Resources/subscriptions/resourceGroups/read`. See ['Azure
		// Resource Manager Resource Provider
		// operations'](https://learn.microsoft.com/azure/role-based-access-control/resource-provider-operations)
		// for details.
		not_actions?: [...string]

		// One or more Disallowed Data Actions, such as `*`,
		// `Microsoft.Resources/subscriptions/resourceGroups/read`. See ['Azure
		// Resource Manager Resource Provider
		// operations'](https://learn.microsoft.com/azure/role-based-access-control/resource-provider-operations)
		// for details.
		not_data_actions?: [...string]
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
