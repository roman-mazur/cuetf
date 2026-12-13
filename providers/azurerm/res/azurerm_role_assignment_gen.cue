package res

azurerm_role_assignment: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_role_assignment")
	close({
		timeouts?: #timeouts

		// The condition that limits the resources that the role can be assigned to.
		condition?: string

		// The version of the condition.
		condition_version?: string

		// The delegated Azure Resource ID which contains a Managed Identity.
		delegated_managed_identity_resource_id?: string

		// The description for this Role Assignment.
		description?: string
		id?:          string

		// The UUID for this Role Assignment. If omitted, a UUID will be generated.
		name?: string

		// The ID of the Principal (User, Group or Service Principal) to assign the Role Definition to.
		principal_id!: string

		// The type of the `principal_id`. It is necessary to explicitly set this
		// attribute when creating Role Assignments if the principal creating the
		// assignment is constrained by ABAC rules that filters on the PrincipalType
		// attribute.
		principal_type?: string

		// The Scoped-ID of the Role Definition.
		role_definition_id?: string

		// The name of a built-in Role.
		role_definition_name?: string

		// The scope at which the Role Assignment applies to, such as
		// `/subscriptions/0b1f6471-1bf0-4dda-aec3-111122223333`,
		// `/subscriptions/0b1f6471-1bf0-4dda-aec3-111122223333/resourceGroups/myGroup`,
		// or
		// `/subscriptions/0b1f6471-1bf0-4dda-aec3-111122223333/resourceGroups/myGroup/providers/Microsoft.Compute/virtualMachines/myVM`,
		// or `/providers/Microsoft.Management/managementGroups/myMG`.
		scope!: string

		// If the `principal_id` is a newly provisioned `Service Principal` set this
		// value to `true` to skip the `Azure Active Directory` check which may fail
		// due to replication lag. This argument is only valid if the `principal_id` is
		// a `Service Principal` identity.
		skip_service_principal_aad_check?: bool
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
