package data

azurerm_policy_assignment: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_policy_assignment")
	close({
		timeouts?: #timeouts

		// The description of this Policy Assignment.
		description?: string

		// The display name of this Policy Assignment.
		display_name?: string

		// Whether this policy is enforced.
		enforce?: bool
		id?:      string

		// The Azure Region in which the resource exists.
		location?: string
		identity?: [...close({
			identity_ids?: [...string]
			principal_id?: string
			tenant_id?:    string
			type?:         string
		})]

		// A JSON mapping of any Metadata for this Policy.
		metadata?: string

		// The name of this Policy Assignment.
		name!: string

		// A JSON mapping of any Parameters for this Policy.
		parameters?: string

		// The ID of the assigned Policy Definition.
		policy_definition_id?: string
		non_compliance_message?: [...close({
			content?:                        string
			policy_definition_reference_id?: string
		})]

		// The ID of the scope this Policy Assignment is assigned to. The `scope_id` can
		// be a subscription ID, a Resource Group ID, a Management Group ID, or an ID
		// of any resource that is assigned with a policy.
		scope_id!:   string
		not_scopes?: [...string]
	})

	#timeouts: close({read?: string})
}
