package res

import "list"

aws_route53_resolver_endpoint: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_route53_resolver_endpoint")
	close({
		ip_address!: matchN(1, [#ip_address, list.MaxItems(10) & list.MinItems(2) & [...#ip_address]])
		timeouts?:   #timeouts
		arn?:        string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:                       string
		direction!:                    string
		host_vpc_id?:                  string
		id?:                           string
		name?:                         string
		protocols?:                    [...string]
		resolver_endpoint_type?:       string
		rni_enhanced_metrics_enabled?: bool
		security_group_ids!:           [...string]
		tags?: [string]:     string
		tags_all?: [string]: string
		target_name_server_metrics_enabled?: bool
	})

	#ip_address: close({
		ip?:        string
		ip_id?:     string
		ipv6?:      string
		subnet_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		update?: string
	})
}
