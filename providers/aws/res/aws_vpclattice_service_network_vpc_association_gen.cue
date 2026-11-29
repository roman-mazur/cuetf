package res

import "list"

aws_vpclattice_service_network_vpc_association: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_vpclattice_service_network_vpc_association")
	close({
		dns_options?: matchN(1, [#dns_options, list.MaxItems(1) & [...#dns_options]])
		timeouts?:    #timeouts
		arn?:         string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:                     string
		created_by?:                 string
		id?:                         string
		private_dns_enabled?:        bool
		security_group_ids?:         [...string]
		service_network_identifier!: string
		status?:                     string
		tags?: [string]:     string
		tags_all?: [string]: string
		vpc_identifier!: string
	})

	#dns_options: close({
		private_dns_preference?:        string
		private_dns_specified_domains?: [...string]
	})

	#timeouts: close({
		create?: string
		delete?: string
		update?: string
	})
}
