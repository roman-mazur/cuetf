package res

azurerm_policy_definition: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_policy_definition")
	close({
		timeouts?: #timeouts

		// The description of the policy definition.
		description?: string

		// The display name of the policy definition.
		display_name!: string
		id?:           string

		// The ID of the Management Group where this policy should be defined.
		management_group_id?: string

		// A JSON string representing additional metadata to include.
		metadata?: string

		// The policy Resource Manager mode that allows you to specify which resource
		// types will be evaluated.
		mode!: string

		// The name of the policy definition.
		name!: string

		// Parameters for the policy definition. This field is a JSON string that allows
		// you to parameterize your policy definition. Reducing the number of
		// parameters forces a new resource to be created.
		parameters?: string

		// The policy rule for the policy definition. This is a JSON string representing
		// the rule that contains an if and a then block.
		policy_rule?: string

		// The policy type.
		policy_type!: string

		// A list of Role Definition ID extracted from `policy_rule` required for remediation.
		role_definition_ids?: [...string]
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
