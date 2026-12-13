package data

azurerm_policy_virtual_machine_configuration_assignment: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_policy_virtual_machine_configuration_assignment")
	close({
		timeouts?: #timeouts

		// Combined hash of the configuration package and parameters.
		assignment_hash?: string

		// A value indicating compliance status of the machine for the assigned guest configuration.
		compliance_status?: string

		// The content hash for the Guest Configuration package.
		content_hash?: string

		// The content URI where the Guest Configuration package is stored.
		content_uri?: string
		id?:          string

		// Date and time, in RFC3339 format, when the machine's compliance status was last checked.
		last_compliance_status_checked?: string

		// The ID of the latest report for the guest configuration assignment.
		latest_report_id?: string

		// The name of the Guest Configuration Assignment.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// Only retrieve Policy Set Definitions from this Management Group.
		virtual_machine_name!: string
	})

	#timeouts: close({read?: string})
}
