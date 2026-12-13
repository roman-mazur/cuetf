package res

azurerm_management_group_policy_exemption: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_management_group_policy_exemption")
	close({
		timeouts?: #timeouts

		// A description to use for this Policy Exemption.
		description?: string

		// A friendly display name to use for this Policy Exemption.
		display_name?: string

		// The category of this policy exemption.
		exemption_category!: string

		// The expiration date and time in UTC ISO 8601 format of this policy exemption.
		expires_on?: string
		id?:         string

		// The Management Group ID where the Policy Exemption should be applied.
		management_group_id!: string

		// A JSON string representing additional metadata to include.
		metadata?: string

		// The name of the Policy Exemption.
		name!: string

		// The ID of the Policy Assignment to be exempted at the specified Scope.
		policy_assignment_id!: string

		// The policy definition reference ID list when the associated policy assignment
		// is an assignment of a Policy Set Definition.
		policy_definition_reference_ids?: [...string]
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
