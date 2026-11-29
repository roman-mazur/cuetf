package data

azurerm_bastion_host: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_bastion_host")
	close({
		timeouts?:           #timeouts
		copy_paste_enabled?: bool
		dns_name?:           string
		file_copy_enabled?:  bool
		id?:                 string
		ip_configuration?: [...close({
			name?:                 string
			public_ip_address_id?: string
			subnet_id?:            string
		})]
		ip_connect_enabled?:        bool
		location?:                  string
		name!:                      string
		private_only_enabled?:      bool
		resource_group_name!:       string
		scale_units?:               number
		session_recording_enabled?: bool
		shareable_link_enabled?:    bool
		sku?:                       string
		tags?: [string]: string
		tunneling_enabled?: bool
		zones?:             [...string]
	})

	#timeouts: close({read?: string})
}
