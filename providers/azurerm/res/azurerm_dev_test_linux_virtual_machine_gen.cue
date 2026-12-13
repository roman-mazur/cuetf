package res

import "list"

azurerm_dev_test_linux_virtual_machine: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_dev_test_linux_virtual_machine")
	close({
		gallery_image_reference!: matchN(1, [
			#gallery_image_reference,
			list.MaxItems(1) & list.MinItems(1) & [...#gallery_image_reference],
		])
		inbound_nat_rule?: matchN(1, [#inbound_nat_rule, [...#inbound_nat_rule]])
		timeouts?:         #timeouts

		// Whether this Virtual Machine can be claimed by users.
		allow_claim?: bool

		// Whether the Virtual Machine should be created without a Public IP Address.
		disallow_public_ip_address?: bool

		// The FQDN of the Virtual Machine.
		fqdn?: string
		id?:   string

		// The name of the Dev Test Lab in which the Virtual Machine should be created.
		lab_name!: string

		// The name of a Subnet within the Dev Test Virtual Network where this machine should exist.
		lab_subnet_name!: string

		// The ID of the Dev Test Virtual Network where this Virtual Machine should be created.
		lab_virtual_network_id!: string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Dev Test Machine.
		name!: string

		// Any notes about the Virtual Machine.
		notes?: string

		// The Password associated with the `username` used to login to this Virtual Machine.
		password?: string

		// The Machine Size to use for this Virtual Machine, such as `Standard_D4_v5`.
		size!:                string
		resource_group_name!: string

		// The SSH Key associated with the `username` used to login to this Virtual Machine.
		ssh_key?: string

		// The type of Storage to use on this Virtual Machine.
		storage_type!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The unique immutable identifier of the Virtual Machine.
		unique_identifier?: string

		// The Username associated with the local administrator on this Virtual Machine.
		username!: string
	})

	#gallery_image_reference: close({
		// The Offer of the Gallery Image.
		offer!: string

		// The Publisher of the Gallery Image.
		publisher!: string

		// The SKU of the Gallery Image.
		sku!: string

		// The Version of the Gallery Image.
		version!: string
	})

	#inbound_nat_rule: close({
		// The Backend Port associated with this NAT Rule.
		backend_port!: number

		// The frontend port associated with this Inbound NAT Rule.
		frontend_port?: number

		// The Protocol used for this NAT Rule.
		protocol!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
