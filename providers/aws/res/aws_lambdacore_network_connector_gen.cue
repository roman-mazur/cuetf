package res

aws_lambdacore_network_connector: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_lambdacore_network_connector")
	close({
		configuration?: matchN(1, [#configuration, [...#configuration]])
		timeouts?:      #timeouts
		arn?:           string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:             string
		latest_version?:     number
		latest_version_arn?: string
		name!:               string
		operator_role!:      string
	})

	#configuration: close({
		vpc_egress_configuration?: matchN(1, [
			_#defs."/$defs/configuration/$defs/vpc_egress_configuration",
			[..._#defs."/$defs/configuration/$defs/vpc_egress_configuration"],
		])
	})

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

	_#defs: "/$defs/configuration/$defs/vpc_egress_configuration": close({
		associated_compute_resource_types!: [...string]
		network_protocol?:                  string
		security_group_ids!:                [...string]
		subnet_ids!:                        [...string]
	})
}
