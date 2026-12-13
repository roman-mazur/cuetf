package res

import "list"

azurerm_management_group_policy_set_definition: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_management_group_policy_set_definition")
	close({
		policy_definition_group?: matchN(1, [#policy_definition_group, [...#policy_definition_group]])
		policy_definition_reference!: matchN(1, [
			#policy_definition_reference,
			list.MinItems(1) & [...#policy_definition_reference],
		])
		timeouts?: #timeouts

		// The description of this Policy Set Definition.
		description?: string

		// The display name of this Policy Set Definition.
		display_name!: string
		id?:           string

		// The ID of the Management Group where this Policy Set Definition should be created.
		management_group_id!: string

		// The metadata for the Policy Set Definition in JSON format.
		metadata?: string

		// The name which should be used for this Policy Set Definition.
		name!: string

		// The parameters for the Policy Set Definition in JSON format. Reducing the
		// number of parameters forces a new resource to be created.
		parameters?: string

		// The Policy Set Definition type.
		policy_type!: string
	})

	#policy_definition_group: close({
		// The ID of a resource that contains additional metadata for this Policy Definition Group.
		additional_metadata_resource_id?: string

		// The category of this Policy Definition Group.
		category?: string

		// The description of this Policy Definition Group.
		description?: string

		// The display name of this Policy Definition Group.
		display_name?: string

		// The name which should be used for this Policy Definition Group.
		name!: string
	})

	#policy_definition_reference: close({
		// Parameter values for the references Policy Definition in JSON format.
		parameter_values?: string

		// The ID of the Policy Definition to include in this Policy Set Definition.
		policy_definition_id!: string

		// A list of Policy Definition Groups names that this Policy Definition Reference belongs to.
		policy_group_names?: [...string]

		// A unique ID within this Policy Set Definition for this Policy Definition Reference.
		reference_id?: string

		// The version of the Policy Definition to use.
		version?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
