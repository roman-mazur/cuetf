package data

azurerm_virtual_wan: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_virtual_wan")
	close({
		timeouts?: #timeouts

		// Whether branch-to-branch traffic is allowed.
		allow_branch_to_branch_traffic?: bool

		// Whether VPN Encryption is disabled.
		disable_vpn_encryption?: bool
		id?:                     string

		// The Azure Region in which the resource exists.
		location?: string

		// The name of this Virtual Wan.
		name!: string

		// The Office365 Local Breakout Category.
		office365_local_breakout_category?: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// Type of Virtual Wan (Basic or Standard).
		sku?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// A list of Virtual Hubs IDs attached to this Virtual WAN.
		virtual_hub_ids?: [...string]

		// A list of VPN Site IDs attached to this Virtual WAN.
		vpn_site_ids?: [...string]
	})

	#timeouts: close({read?: string})
}
