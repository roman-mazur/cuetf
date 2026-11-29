package res

aws_db_subnet_group: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_db_subnet_group")
	close({
		arn?:         string
		description?: string
		id?:          string
		name?:        string
		name_prefix?: string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:                  string
		subnet_ids!:              [...string]
		supported_network_types?: [...string]
		tags?: [string]:     string
		tags_all?: [string]: string
		vpc_id?: string
	})
}
