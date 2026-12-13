package data

azurerm_app_configuration: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_app_configuration")
	close({
		timeouts?: #timeouts

		// The data plane proxy authentication mode.
		data_plane_proxy_authentication_mode?: string

		// Whether data plane proxy Private Link delegation is enabled.
		data_plane_proxy_private_link_delegation_enabled?: bool
		encryption?: [...close({
			identity_client_id?:       string
			key_vault_key_identifier?: string
		})]

		// The Endpoint used to access this App Configuration.
		endpoint?: string

		// Whether local authentication methods are enabled.
		local_auth_enabled?: bool
		id?:                 string

		// The Azure Region in which the resource exists.
		location?: string
		identity?: [...close({
			identity_ids?: [...string]
			principal_id?: string
			tenant_id?:    string
			type?:         string
		})]

		// The Name of this App Configuration.
		name!: string

		// The Public Network Access setting of this App Configuration.
		public_network_access?: string

		// Whether Purge Protection is enabled.
		purge_protection_enabled?: bool

		// The name of the resource group in which the resource is located.
		resource_group_name!: string
		primary_read_key?: [...close({
			connection_string?: string
			id?:                string
			secret?:            string
		})]

		// The name of the SKU used for this App Configuration.
		sku?: string
		primary_write_key?: [...close({
			connection_string?: string
			id?:                string
			secret?:            string
		})]

		// The number of days that items should be retained for once soft-deleted.
		soft_delete_retention_days?: number

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
		public_network_access_enabled?: bool
		replica?: [...close({
			endpoint?: string
			id?:       string
			location?: string
			name?:     string
		})]
		secondary_read_key?: [...close({
			connection_string?: string
			id?:                string
			secret?:            string
		})]
		secondary_write_key?: [...close({
			connection_string?: string
			id?:                string
			secret?:            string
		})]
	})

	#timeouts: close({read?: string})
}
