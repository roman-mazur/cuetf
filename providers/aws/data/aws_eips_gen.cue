package data

aws_eips: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/aws_eips")
	close({
		filter?:         matchN(1, [#filter, [...#filter]])
		timeouts?:       #timeouts
		allocation_ids?: [...string]

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:     string
		id?:         string
		public_ips?: [...string]
		tags?: [string]: string
	})

	#filter: close({
		name!:   string
		values!: [...string]
	})

	#timeouts: close({read?: string})
}
