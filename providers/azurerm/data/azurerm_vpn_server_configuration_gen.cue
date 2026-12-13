package data

azurerm_vpn_server_configuration: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_vpn_server_configuration")
	close({
		timeouts?: #timeouts
		azure_active_directory_authentication?: [...close({
			audience?: string
			issuer?:   string
			tenant?:   string
		})]

		// The Azure Region in which the resource exists.
		location?: string
		client_revoked_certificate?: [...close({
			name?:       string
			thumbprint?: string
		})]

		// The Name of the VPN Server Configuration.
		name!: string
		client_root_certificate?: [...close({
			name?:             string
			public_cert_data?: string
		})]

		// The name of the resource group in which the resource is located.
		resource_group_name!: string
		id?:                  string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
		ipsec_policy?: [...close({
			dh_group?:               string
			ike_encryption?:         string
			ike_integrity?:          string
			ipsec_encryption?:       string
			ipsec_integrity?:        string
			pfs_group?:              string
			sa_data_size_kilobytes?: number
			sa_lifetime_seconds?:    number
		})]

		// The list of Authentication Types applicable for the VPN Server Configuration.
		vpn_authentication_types?: [...string]

		// The list of VPN Protocols to use for the VPN Server Configuration.
		vpn_protocols?: [...string]
		radius?: [...close({
			client_root_certificate?: [...close({
				name?:       string
				thumbprint?: string
			})]
			server?: [...close({
				address?: string
				score?:   number
				secret?:  string
			})]
			server_root_certificate?: [...close({
				name?:             string
				public_cert_data?: string
			})]
		})]
	})

	#timeouts: close({read?: string})
}
