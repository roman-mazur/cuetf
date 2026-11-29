package res

aws_codeguruprofiler_profiling_group: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_codeguruprofiler_profiling_group")
	close({
		agent_orchestration_config?: matchN(1, [#agent_orchestration_config, [...#agent_orchestration_config]])
		arn?:                        string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:           string
		compute_platform?: string
		id?:               string
		name!:             string
		tags?: [string]:     string
		tags_all?: [string]: string
	})

	#agent_orchestration_config: close({profiling_enabled!: bool})
}
