package res

import "list"

azurerm_bastion_host: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_bastion_host")
	close({
		ip_configuration?: matchN(1, [#ip_configuration, list.MaxItems(1) & [...#ip_configuration]])
		timeouts?:         #timeouts

		// Whether Copy/Paste feature is enabled for the Bastion Host.
		copy_paste_enabled?: bool

		// The FQDN for the Bastion Host.
		dns_name?: string

		// Whether File Copy feature is enabled for the Bastion Host.
		file_copy_enabled?: bool
		id?:                string

		// Whether IP Connect feature is enabled for the Bastion Host.
		ip_connect_enabled?: bool

		// Whether Kerberos authentication feature is enabled for the Bastion Host.
		kerberos_enabled?: bool

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Bastion Host.
		name!: string

		// Whether Private-Only deployment is enabled for the Bastion Host.
		private_only_enabled?: bool

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The number of scale units with which to provision the Bastion Host.
		scale_units?: number

		// Whether Session Recording feature is enabled for the Bastion Host.
		session_recording_enabled?: bool

		// Whether Shareable Link feature is enabled for the Bastion Host.
		shareable_link_enabled?: bool

		// The SKU of the Bastion Host.
		sku?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// Whether Tunneling feature is enabled for the Bastion Host.
		tunneling_enabled?: bool

		// The ID of the Virtual Network for the Developer Bastion Host.
		virtual_network_id?: string

		// A set of availability zones to deploy to.
		zones?: [...string]
	})

	#ip_configuration: close({
		// The name of the IP configuration.
		name!: string

		// Reference to a Public IP Address to associate with this Bastion Host.
		public_ip_address_id?: string

		// Reference to a subnet in which this Bastion Host has been created.
		subnet_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
