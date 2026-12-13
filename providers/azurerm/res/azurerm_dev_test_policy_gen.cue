package res

azurerm_dev_test_policy: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_dev_test_policy")
	close({
		timeouts?: #timeouts

		// A description for the Policy.
		description?: string

		// The Evaluation Type used for this Policy.
		evaluator_type!: string

		// The Fact Data for this Policy.
		fact_data?: string
		id?:        string

		// The name of the Dev Test Lab in which the Policy should be created.
		lab_name!: string

		// The name of the Dev Test Policy.
		name!: string

		// The name of the Policy Set within the Dev Test Lab where this policy should be created.
		policy_set_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
		resource_group_name!: string

		// The Threshold for this Policy.
		threshold!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
