package res

import "list"

azurerm_vpn_server_configuration_policy_group: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_vpn_server_configuration_policy_group")
	close({
		policy!:   matchN(1, [#policy, list.MinItems(1) & [...#policy]])
		timeouts?: #timeouts
		id?:       string

		// Whether this is the default VPN Server Configuration Policy Group.
		is_default?: bool

		// The name which should be used for this VPN Server Configuration Policy Group.
		name!: string

		// The priority of this VPN Server Configuration Policy Group.
		priority?: number

		// The ID of the VPN Server Configuration that the VPN Server Configuration Policy Group belongs to.
		vpn_server_configuration_id!: string
	})

	#policy: close({
		// The name of the VPN Server Configuration Policy member.
		name!: string

		// The attribute type of the VPN Server Configuration Policy member.
		type!: string

		// The value of the attribute that is used for the VPN Server Configuration Policy member.
		value!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
