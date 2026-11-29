package res

aws_msk_vpc_connection: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_msk_vpc_connection")
	close({
		arn?:            string
		authentication!: string
		client_subnets!: [...string]
		id?:             string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:          string
		security_groups!: [...string]
		tags?: [string]:     string
		tags_all?: [string]: string
		target_cluster_arn!: string
		vpc_id!:             string
	})
}
