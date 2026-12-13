package res

import "list"

azurerm_dev_test_virtual_network: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_dev_test_virtual_network")
	close({
		subnet?:   matchN(1, [#subnet, list.MaxItems(1) & [...#subnet]])
		timeouts?: #timeouts

		// A description for the Virtual Network.
		description?: string
		id?:          string

		// The name of the Dev Test Lab in which the Virtual Network should be created.
		lab_name!: string

		// The name of the Dev Test Virtual Network.
		name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
		resource_group_name!: string

		// The unique immutable identifier of the Dev Test Virtual Network.
		unique_identifier?: string
	})

	#subnet: close({
		shared_public_ip_address?: matchN(1, [
			_#defs."/$defs/subnet/$defs/shared_public_ip_address",
			list.MaxItems(1) & [..._#defs."/$defs/subnet/$defs/shared_public_ip_address"],
		])

		// The name of the Subnet for this Virtual Network.
		name?: string

		// Whether this subnet can be used for creating Virtual Machines.
		use_in_virtual_machine_creation?: string

		// Whether Virtual Machines in this Subnet can use Public IP Addresses.
		use_public_ip_address?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/subnet/$defs/shared_public_ip_address": close({
		allowed_ports?: matchN(1, [
			_#defs."/$defs/subnet/$defs/shared_public_ip_address/$defs/allowed_ports",
			[..._#defs."/$defs/subnet/$defs/shared_public_ip_address/$defs/allowed_ports"],
		])
	})

	_#defs: "/$defs/subnet/$defs/shared_public_ip_address/$defs/allowed_ports": close({
		// The port on the Virtual Machine that the traffic will be sent to.
		backend_port?: number

		// The transport protocol that the traffic will use.
		transport_protocol?: string
	})
}
