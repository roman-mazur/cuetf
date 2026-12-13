package res

azurerm_marketplace_role_assignment: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_marketplace_role_assignment")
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

		// A unique UUID/GUID for this Role Assignment - one will be generated if not specified.
		name?: string

		// The ID of the Principal (User, Group or Service Principal) to assign the Role Definition to.
		principal_id!: string

		// The type of the `principal_id`, e.g. User, Group, Service Principal, Application, etc.
		principal_type?: string

		// The Scoped-ID of the Role Definition.
		role_definition_id?: string

		// The name of a built-in Role.
		role_definition_name?: string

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
	})
}
