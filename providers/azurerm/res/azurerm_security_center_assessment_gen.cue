package res

import "list"

azurerm_security_center_assessment: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_security_center_assessment")
	close({
		status!:   matchN(1, [#status, list.MaxItems(1) & list.MinItems(1) & [...#status]])
		timeouts?: #timeouts

		// A map of additional data to associate with the assessment.
		additional_data?: [string]: string

		// The ID of the security Assessment policy to apply to this resource.
		assessment_policy_id!: string
		id?:                   string

		// The ID of the target resource.
		target_resource_id!: string
	})

	#status: close({
		// The cause of the assessment status.
		cause?: string

		// The programmatic code of the assessment status.
		code!: string

		// The human readable description of the assessment status.
		description?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
