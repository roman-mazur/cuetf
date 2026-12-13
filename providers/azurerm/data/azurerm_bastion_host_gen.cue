package data

azurerm_bastion_host: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_bastion_host")
	close({
		timeouts?: #timeouts

		// Whether the copy/paste feature is enabled for the Bastion Host.
		copy_paste_enabled?: bool

		// The FQDN for the Bastion Host.
		dns_name?: string

		// Whether the file copy feature is enabled for the Bastion Host.
		file_copy_enabled?: bool
		id?:                string

		// Whether the IP connect feature is enabled for the Bastion Host.
		ip_connect_enabled?: bool
		ip_configuration?: [...close({
			name?:                 string
			public_ip_address_id?: string
			subnet_id?:            string
		})]

		// The Azure Region in which the resource exists.
		location?: string

		// The name of the Bastion Host.
		name!: string

		// Whether Private-Only deployment is enabled for the Bastion Host.
		private_only_enabled?: bool

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The number of scale units provisioned for the Bastion Host.
		scale_units?: number

		// Whether the session recording feature is enabled for the Bastion Host.
		session_recording_enabled?: bool

		// Whether the shareable link feature is enabled for the Bastion Host.
		shareable_link_enabled?: bool

		// The SKU of the Bastion Host.
		sku?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// Whether the tunneling feature is enabled for the Bastion Host.
		tunneling_enabled?: bool

		// A list of availability zones the resource is deployed to.
		zones?: [...string]
	})

	#timeouts: close({read?: string})
}
