package data

azurerm_policy_set_definition: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_policy_set_definition")
	close({
		timeouts?: #timeouts

		// The Description of the Policy Set Definition.
		description?: string

		// The display name of the Policy Set Definition.
		display_name?: string
		id?:           string

		// Only retrieve Policy Set Definitions from this Management Group.
		management_group_name?: string

		// Any Metadata defined in the Policy Set Definition.
		metadata?: string

		// The name of the Policy Set Definition.
		name?: string

		// Any Parameters defined in the Policy Set Definition.
		parameters?: string

		// The policy definitions contained within the Policy Set Definition.
		policy_definitions?: string
		policy_definition_group?: [...close({
			additional_metadata_resource_id?: string
			category?:                        string
			description?:                     string
			display_name?:                    string
			name?:                            string
		})]

		// The Type of the Policy Set Definition.
		policy_type?: string
		policy_definition_reference?: [...close({
			parameter_values?: string
			parameters?: [string]: string
			policy_definition_id?: string
			policy_group_names?:   [...string]
			reference_id?:         string
		})]
	})

	#timeouts: close({read?: string})
}
