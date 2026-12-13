package res

import "list"

azurerm_cdn_frontdoor_security_policy: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_cdn_frontdoor_security_policy")
	close({
		security_policies!: matchN(1, [
			#security_policies,
			list.MaxItems(1) & list.MinItems(1) & [...#security_policies],
		])
		timeouts?: #timeouts

		// The Front Door Profile Resource ID that is linked to this Front Door Security Policy.
		cdn_frontdoor_profile_id!: string
		id?:                       string

		// The name which should be used for this Front Door Security Policy.
		name!: string
	})

	#security_policies: close({
		firewall!: matchN(1, [
			_#defs."/$defs/security_policies/$defs/firewall",
			list.MaxItems(1) & list.MinItems(1) & [..._#defs."/$defs/security_policies/$defs/firewall"],
		])
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/security_policies/$defs/firewall": close({
		association!: matchN(1, [
			_#defs."/$defs/security_policies/$defs/firewall/$defs/association",
			list.MaxItems(1) & list.MinItems(1) & [
				..._#defs."/$defs/security_policies/$defs/firewall/$defs/association"
			],
		])

		// The Resource ID of the Front Door Firewall Policy that should be linked to
		// this Front Door Security Policy.
		cdn_frontdoor_firewall_policy_id!: string
	})

	_#defs: "/$defs/security_policies/$defs/firewall/$defs/association": close({
		domain!: matchN(1, [
			_#defs."/$defs/security_policies/$defs/firewall/$defs/association/$defs/domain",
			list.MaxItems(500) & list.MinItems(1) & [
				..._#defs."/$defs/security_policies/$defs/firewall/$defs/association/$defs/domain"
			],
		])

		// The list of paths to match for this Firewall Policy.
		patterns_to_match!: [...string]
	})

	_#defs: "/$defs/security_policies/$defs/firewall/$defs/association/$defs/domain": close({
		// Whether the Front Door Custom Domain or Front Door Endpoint is active.
		active?: bool

		// The Resource ID of the **Front Door Custom Domain** or **Front Door
		// Endpoint** that should be bound to this Front Door Security Policy.
		cdn_frontdoor_domain_id!: string
	})
}
