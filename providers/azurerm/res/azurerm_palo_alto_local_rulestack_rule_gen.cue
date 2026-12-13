package res

import "list"

azurerm_palo_alto_local_rulestack_rule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_palo_alto_local_rulestack_rule")
	close({
		category?:    matchN(1, [#category, list.MaxItems(1) & [...#category]])
		destination!: matchN(1, [#destination, list.MaxItems(1) & list.MinItems(1) & [...#destination]])
		source!:      matchN(1, [#source, list.MaxItems(1) & list.MinItems(1) & [...#source]])
		timeouts?:    #timeouts

		// The action to take on the rule being triggered.
		action!: string

		// A list of Applications.
		applications!: [...string]

		// The comment for Audit purposes.
		audit_comment?: string

		// The type of Decryption to perform on the rule.
		decryption_rule_type?: string

		// The description for the rule.
		description?: string

		// Whether this Rule should be enabled.
		enabled?: bool
		id?:      string

		// The ID of the certificate for inbound inspection. Only valid when
		// `decryption_rule_type` is set to `SSLInboundInspection`.
		inspection_certificate_id?: string

		// Whether Logging should be enabled.
		logging_enabled?: bool

		// The name which should be used for this Palo Alto Local Rulestack Rule.
		name!: string

		// Whether the inverse of the Destination configuration should be used.
		negate_destination?: bool

		// Whether the inverse of the Source configuration should be used.
		negate_source?: bool

		// The Priority of this rule. Rules are executed in numerical order.
		priority!: number

		// The Protocol and port to use in the form `[protocol]:[port_number]` e.g.
		// `TCP:8080` or `UDP:53`, a port range in the form
		// `[protocol]:[start_port]-[end_port]` e.g. `TCP:1024-1206`, or one of `any`
		// and `application-default`.
		protocol?: string

		// A list of Protocol:Port entries. E.g. `[ "TCP:80", "UDP:5431" ]`. Each entry
		// may also be a port range in the form `[protocol]:[start_port]-[end_port]`
		// e.g. `TCP:1024-1206`.
		protocol_ports?: [...string]

		// The ID of the Local Rulestack in which to create this Rule.
		rulestack_id!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#category: close({
		// A list of URL categories to match.
		custom_urls!: [...string]

		// A list of feeds to match.
		feeds?: [...string]
	})

	#destination: close({
		// A list of CIDR ranges.
		cidrs?: [...string]

		// A list of ISO3361-1 Alpha-2 Country codes.
		countries?: [...string]

		// A list of Feeds.
		feeds?: [...string]

		// A list of FQDN lists.
		local_rulestack_fqdn_list_ids?: [...string]

		// A list of Prefix Lists.
		local_rulestack_prefix_list_ids?: [...string]
	})

	#source: close({
		// A list of CIDRs.
		cidrs?: [...string]

		// A list of ISO3361-1 Alpha-2 Country codes.
		countries?: [...string]

		// A list of Feeds.
		feeds?: [...string]

		// A list of Prefix Lists.
		local_rulestack_prefix_list_ids?: [...string]
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
