package res

azurerm_security_center_assessment_policy: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_security_center_assessment_policy")
	close({
		timeouts?: #timeouts

		// A list of the categories of resource that is at risk when the Security Center
		// Assessment is unhealthy.
		categories?: [...string]

		// The description of the Security Center Assessment.
		description!: string

		// The user-friendly display name of the Security Center Assessment.
		display_name!: string
		id?:           string

		// The implementation effort which is used to remediate the Security Center Assessment.
		implementation_effort?: string

		// The GUID as the name of the Security Center Assessment Policy.
		name?: string

		// The description which is used to mitigate the security issue.
		remediation_description?: string

		// The severity level of the Security Center Assessment.
		severity?: string

		// A list of the threat impacts for the Security Center Assessment.
		threats?: [...string]

		// The user impact of the Security Center Assessment.
		user_impact?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
