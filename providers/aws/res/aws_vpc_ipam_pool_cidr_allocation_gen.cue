package res

aws_vpc_ipam_pool_cidr_allocation: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_vpc_ipam_pool_cidr_allocation")
	close({
		cidr?:                    string
		description?:             string
		disallowed_cidrs?:        [...string]
		id?:                      string
		ipam_pool_allocation_id?: string
		ipam_pool_id!:            string
		netmask_length?:          number

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:         string
		resource_id?:    string
		resource_owner?: string
		resource_type?:  string
		tags?: [string]:     string
		tags_all?: [string]: string
	})
}
