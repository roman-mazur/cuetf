package res

aws_lambdaweb_function_endpoint: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_lambdaweb_function_endpoint")
	close({
		revision_weight?: matchN(1, [#revision_weight, [...#revision_weight]])
		scaling_config?:  matchN(1, [#scaling_config, [...#scaling_config]])
		throttle_config?: matchN(1, [#throttle_config, [...#throttle_config]])
		timeouts?:        #timeouts
		arn?:             string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:               string
		auth_type!:            string
		auto_deployment_mode?: string
		description?:          string
		domain_name?:          string
		endpoint_name!:        string
		endpoint_type!:        string
		function_name!:        string
		regional_domain_names?: [string]: string
		regions?: [...string]
	})

	#revision_weight: close({
		revision_id!: string
		weight!:      number
	})

	#scaling_config: close({max_environments!: number})

	#throttle_config: close({rate_limit!: number})

	#timeouts: close({
		// A string that can be [parsed as a
		// duration](https://pkg.go.dev/time#ParseDuration) consisting of numbers and
		// unit suffixes, such as "30s" or "2h45m". Valid time units are "s" (seconds),
		// "m" (minutes), "h" (hours).
		create?: string

		// A string that can be [parsed as a
		// duration](https://pkg.go.dev/time#ParseDuration) consisting of numbers and
		// unit suffixes, such as "30s" or "2h45m". Valid time units are "s" (seconds),
		// "m" (minutes), "h" (hours). Setting a timeout for a Delete operation is only
		// applicable if changes are saved into state before the destroy operation
		// occurs.
		delete?: string

		// A string that can be [parsed as a
		// duration](https://pkg.go.dev/time#ParseDuration) consisting of numbers and
		// unit suffixes, such as "30s" or "2h45m". Valid time units are "s" (seconds),
		// "m" (minutes), "h" (hours).
		update?: string
	})
}
