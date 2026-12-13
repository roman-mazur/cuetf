package res

azurerm_virtual_wan: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_virtual_wan")
	close({
		timeouts?: #timeouts

		// Boolean flag to specify whether branch to branch traffic is allowed.
		allow_branch_to_branch_traffic?: bool

		// Boolean flag to specify whether VPN encryption is disabled.
		disable_vpn_encryption?: bool
		id?:                     string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Virtual WAN.
		name!: string

		// The Office365 local breakout category.
		office365_local_breakout_category?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The Virtual WAN type.
		type?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
