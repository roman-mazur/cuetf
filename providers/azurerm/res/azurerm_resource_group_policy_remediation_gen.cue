package res

azurerm_resource_group_policy_remediation: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_resource_group_policy_remediation")
	close({
		timeouts?: #timeouts

		// A number between 0.0 to 1.0 representing the percentage failure threshold.
		// The remediation will fail if the percentage of failed remediation operations
		// (i.e. failed deployments) exceeds this threshold.
		failure_percentage?: number
		id?:                 string

		// A list of the resource locations that will be remediated.
		location_filters?: [...string]

		// The name of the Policy Remediation.
		name!: string

		// How many resources to remediate at any given time. Can be used to increase or
		// reduce the pace of the remediation. If not provided, the default parallel
		// deployments value is used.
		parallel_deployments?: number

		// The ID of the Policy Assignment that should be remediated.
		policy_assignment_id!: string

		// The unique ID for the policy definition reference within the Policy Set
		// Definition that should be remediated.
		policy_definition_reference_id?: string

		// The max number of resources that can be remediated by the remediation job. If
		// not provided, the default resource count is used.
		resource_count?: number

		// The way that resources to remediate are discovered.
		resource_discovery_mode?: string

		// The Resource Group ID at which the Policy Remediation should be applied.
		resource_group_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
