package res

aws_config_organization_custom_policy_rule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_config_organization_custom_policy_rule")
	close({
		timeouts?: #timeouts
		arn?:      string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:                      string
		debug_log_delivery_accounts?: [...string]
		description?:                 string
		excluded_accounts?:           [...string]
		id?:                          string
		input_parameters?:            string
		maximum_execution_frequency?: string
		name!:                        string
		policy_runtime!:              string
		policy_text!:                 string
		resource_id_scope?:           string
		resource_types_scope?:        [...string]
		tag_key_scope?:               string
		tag_value_scope?:             string
		trigger_types!:               [...string]
	})

	#timeouts: close({
		create?: string
		delete?: string
		update?: string
	})
}
