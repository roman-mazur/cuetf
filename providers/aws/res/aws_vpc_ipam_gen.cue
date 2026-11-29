package res

import "list"

aws_vpc_ipam: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_vpc_ipam")
	close({
		operating_regions!: matchN(1, [#operating_regions, list.MinItems(1) & [...#operating_regions]])
		timeouts?:          #timeouts
		arn?:               string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:                                    string
		cascade?:                                   bool
		default_resource_discovery_association_id?: string
		default_resource_discovery_id?:             string
		description?:                               string
		enable_private_gua?:                        bool
		id?:                                        string
		metered_account?:                           string
		private_default_scope_id?:                  string
		public_default_scope_id?:                   string
		scope_count?:                               number
		tags?: [string]:     string
		tags_all?: [string]: string
		tier?: string
	})

	#operating_regions: close({region_name!: string})

	#timeouts: close({
		create?: string
		delete?: string
		update?: string
	})
}
