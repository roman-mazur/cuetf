package res

aws_wafv2_regex_pattern_set: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_wafv2_regex_pattern_set")
	close({
		regular_expression?: matchN(1, [#regular_expression, [...#regular_expression]])
		arn?:                string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:      string
		description?: string
		id?:          string
		lock_token?:  string
		name?:        string
		name_prefix?: string
		scope!:       string
		tags?: [string]:     string
		tags_all?: [string]: string
	})

	#regular_expression: close({regex_string!: string})
}
