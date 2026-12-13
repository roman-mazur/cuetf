package data

azurerm_policy_definition_built_in: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_policy_definition_built_in")
	close({
		timeouts?: #timeouts

		// The Description of the Policy.
		description?: string

		// The display name of the Policy Definition.
		display_name?: string
		id?:           string

		// Only retrieve Policy Definitions from this Management Group.
		management_group_name?: string

		// Any Metadata defined in the Policy.
		metadata?: string

		// The Mode of the Policy.
		mode?: string

		// The name of the Policy Definition.
		name?: string

		// Any Parameters defined in the Policy.
		parameters?: string

		// The Rule as defined (in JSON) in the Policy.
		policy_rule?: string

		// The Type of the Policy.
		policy_type?: string

		// A list of Role Definition ID extracted from `policy_rule` required for remediation.
		role_definition_ids?: [...string]

		// The Type of Policy.
		type?: string
	})

	#timeouts: close({read?: string})
}
