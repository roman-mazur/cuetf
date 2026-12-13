package res

import "list"

azurerm_network_profile: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_network_profile")
	close({
		container_network_interface!: matchN(1, [
			#container_network_interface,
			list.MaxItems(1) & list.MinItems(1) & [...#container_network_interface],
		])
		timeouts?: #timeouts

		// A list of Container Network Interface IDs.
		container_network_interface_ids?: [...string]
		id?:                              string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Network Profile.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#container_network_interface: close({
		ip_configuration!: matchN(1, [
			_#defs."/$defs/container_network_interface/$defs/ip_configuration",
			list.MinItems(1) & [..._#defs."/$defs/container_network_interface/$defs/ip_configuration"],
		])

		// The name of the IP Configuration.
		name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/container_network_interface/$defs/ip_configuration": close({
		// The name of the IP Configuration.
		name!: string

		// Reference to the subnet associated with the IP Configuration.
		subnet_id!: string
	})
}
