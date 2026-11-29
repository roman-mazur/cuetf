package res

aws_wafregional_ipset: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_wafregional_ipset")
	close({
		ip_set_descriptor?: matchN(1, [#ip_set_descriptor, [...#ip_set_descriptor]])
		arn?:               string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?: string
		id?:     string
		name!:   string
	})

	#ip_set_descriptor: close({
		type!:  string
		value!: string
	})
}
