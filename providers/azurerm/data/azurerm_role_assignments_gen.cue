package data

azurerm_role_assignments: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_role_assignments")
	close({
		timeouts?: #timeouts
		id?:       string

		// Whether to limit the result exactly at the specified scope and not above or below it.
		limit_at_scope?: bool

		// The principal ID to filter the list of Role Assignments against.
		principal_id?: string

		// The scope at which to list Role Assignments.
		scope!: string
		role_assignments?: [...close({
			condition?:                              string
			condition_version?:                      string
			delegated_managed_identity_resource_id?: string
			description?:                            string
			principal_id?:                           string
			principal_type?:                         string
			role_assignment_id?:                     string
			role_assignment_name?:                   string
			role_assignment_scope?:                  string
			role_definition_id?:                     string
		})]

		// The tenant ID for cross-tenant requests.
		tenant_id?: string
	})

	#timeouts: close({read?: string})
}
