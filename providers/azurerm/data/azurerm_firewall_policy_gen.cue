package data

azurerm_firewall_policy: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_firewall_policy")
	close({
		timeouts?:       #timeouts
		base_policy_id?: string

		// The Azure Region in which the resource exists.
		location?:       string
		child_policies?: [...string]

		// The name of this Firewall Policy.
		name!: string
		dns?: [...close({
			network_rule_fqdn_enabled?: bool
			proxy_enabled?:             bool
			servers?:                   [...string]
		})]

		// The name of the resource group in which the resource is located.
		resource_group_name!: string
		firewalls?:           [...string]

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
		id?:                     string
		rule_collection_groups?: [...string]
		threat_intelligence_allowlist?: [...close({
			fqdns?:        [...string]
			ip_addresses?: [...string]
		})]
		threat_intelligence_mode?: string
	})

	#timeouts: close({read?: string})
}
