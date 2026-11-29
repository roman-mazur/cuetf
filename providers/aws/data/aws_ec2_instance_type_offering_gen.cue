package data

aws_ec2_instance_type_offering: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/aws_ec2_instance_type_offering")
	close({
		filter?:   matchN(1, [#filter, [...#filter]])
		timeouts?: #timeouts
		id?:       string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:                   string
		instance_type?:            string
		location?:                 string
		location_type?:            string
		preferred_instance_types?: [...string]
	})

	#filter: close({
		name!:   string
		values!: [...string]
	})

	#timeouts: close({read?: string})
}
