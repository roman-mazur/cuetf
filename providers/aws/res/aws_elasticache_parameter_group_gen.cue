package res

aws_elasticache_parameter_group: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_elasticache_parameter_group")
	close({
		parameter?: matchN(1, [#parameter, [...#parameter]])
		arn?:       string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:      string
		description?: string
		family!:      string
		id?:          string
		name!:        string
		tags?: [string]:     string
		tags_all?: [string]: string
	})

	#parameter: close({
		name!:  string
		value!: string
	})
}
