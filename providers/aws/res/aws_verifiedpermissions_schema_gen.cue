package res

aws_verifiedpermissions_schema: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_verifiedpermissions_schema")
	close({
		definition?: matchN(1, [#definition, [...#definition]])
		id?:         string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:          string
		namespaces?:      [...string]
		policy_store_id!: string
	})

	#definition: close({value!: string})
}
