package data

aws_vpc: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/aws_vpc")
	close({
		filter?:   matchN(1, [#filter, [...#filter]])
		timeouts?: #timeouts
		arn?:      string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:     string
		cidr_block?: string
		cidr_block_associations?: [...close({
			association_id?: string
			cidr_block?:     string
			state?:          string
		})]
		default?:                              bool
		dhcp_options_id?:                      string
		enable_dns_hostnames?:                 bool
		enable_dns_support?:                   bool
		enable_network_address_usage_metrics?: bool
		id?:                                   string
		instance_tenancy?:                     string
		ipv6_cidr_block_associations?: [...close({
			association_id?:         string
			ip_source?:              string
			ipv6_address_attribute?: string
			ipv6_cidr_block?:        string
			ipv6_pool?:              string
			network_border_group?:   string
			state?:                  string
		})]
		main_route_table_id?: string
		network_firewall_association?: [...close({
			firewall_arn?:               string
			firewall_mode?:              string
			firewall_onboarding_status?: string
		})]
		owner_id?: string
		state?:    string
		tags?: [string]: string
	})

	#filter: close({
		name!:   string
		values!: [...string]
	})

	#timeouts: close({read?: string})
}
