package res

import "list"

azurerm_dedicated_hardware_security_module: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_dedicated_hardware_security_module")
	close({
		management_network_profile?: matchN(1, [
			#management_network_profile,
			list.MaxItems(1) & [...#management_network_profile],
		])
		network_profile!: matchN(1, [#network_profile, list.MaxItems(1) & list.MinItems(1) & [...#network_profile]])
		timeouts?:        #timeouts
		id?:              string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Dedicated Hardware Security Module.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The SKU name of the Dedicated Hardware Security Module.
		sku_name!: string

		// The ID of the stamp.
		stamp_id?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// A set of availability zones to deploy to.
		zones?: [...string]
	})

	#management_network_profile: close({
		// The private IPv4 address of the network interface.
		network_interface_private_ip_addresses!: [...string]

		// The ID of the subnet.
		subnet_id!: string
	})

	#network_profile: close({
		// The private IPv4 address of the network interface.
		network_interface_private_ip_addresses!: [...string]

		// The ID of the subnet.
		subnet_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
