package res

import "list"

azurerm_app_configuration: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_app_configuration")
	close({
		encryption?: matchN(1, [#encryption, list.MaxItems(1) & [...#encryption]])
		identity?:   matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		replica?:    matchN(1, [#replica, [...#replica]])
		timeouts?:   #timeouts

		// The data plane proxy authentication mode.
		data_plane_proxy_authentication_mode?: string

		// Whether data plane proxy Private Link delegation is enabled.
		data_plane_proxy_private_link_delegation_enabled?: bool

		// The URL of the App Configuration.
		endpoint?: string
		id?:       string

		// Whether local authentication methods is enabled.
		local_auth_enabled?: bool

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the App Configuration.
		name!: string

		// The Public Network Access setting of the App Configuration.
		public_network_access?: string
		primary_read_key?: [...close({
			connection_string?: string
			id?:                string
			secret?:            string
		})]

		// Whether Purge Protection is enabled. This field only works for `standard` SKU.
		purge_protection_enabled?: bool
		primary_write_key?: [...close({
			connection_string?: string
			id?:                string
			secret?:            string
		})]

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The SKU name of the App Configuration.
		sku?: string

		// The number of days that items should be retained for once soft-deleted. This
		// field only works for `standard` SKU.
		soft_delete_retention_days?: number

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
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

	#encryption: close({
		// The client ID of the identity which will be used to access Key Vault.
		identity_client_id?: string

		// The URI of the Key Vault Key used to encrypt data.
		key_vault_key_identifier?: string
	})

	#identity: close({
		// A set of User Assigned Managed Identity IDs to assign to this resource.
		identity_ids?: [...string]

		// The Principal ID associated with this Managed Service Identity.
		principal_id?: string

		// The Tenant ID associated with this Managed Service Identity.
		tenant_id?: string

		// The type of Managed Service Identity to configure on this resource.
		type!: string
	})

	#replica: close({
		// The URL of the App Configuration Replica.
		endpoint?: string

		// The ID of the App Configuration Replica.
		id?: string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the replica.
		name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
