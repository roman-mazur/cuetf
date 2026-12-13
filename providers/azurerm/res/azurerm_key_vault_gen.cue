package res

import "list"

azurerm_key_vault: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_key_vault")
	close({
		network_acls?: matchN(1, [#network_acls, list.MaxItems(1) & [...#network_acls]])
		timeouts?:     #timeouts
		access_policy?: [...close({
			application_id?:          string
			certificate_permissions?: [...string]
			key_permissions?:         [...string]
			object_id?:               string
			secret_permissions?:      [...string]
			storage_permissions?:     [...string]
			tenant_id?:               string
		})]

		// Boolean flag to specify whether Azure Virtual Machines are permitted to
		// retrieve certificates stored as secrets from the Key Vault.
		enabled_for_deployment?: bool

		// Boolean flag to specify whether Azure Disk Encryption is permitted to
		// retrieve secrets from the vault and unwrap keys.
		enabled_for_disk_encryption?: bool

		// Boolean flag to specify whether Azure Resource Manager is permitted to
		// retrieve secrets from the Key Vault.
		enabled_for_template_deployment?: bool

		// The Azure Region in which to provision the resource.
		location!: string
		id?:       string

		// The name of the Key Vault. The name must be globally unique. If the vault is
		// in a recoverable state then the vault will need to be purged before reusing
		// the name.
		name!: string

		// Whether public network access is allowed for this Key Vault.
		public_network_access_enabled?: bool

		// Whether Purge Protection is enabled for this Key Vault.
		purge_protection_enabled?: bool

		// Boolean flag to specify whether Azure Key Vault uses Role Based Access
		// Control (RBAC) for authorization of data actions.
		rbac_authorization_enabled!: bool

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The Name of the SKU used for this Key Vault.
		sku_name!: string

		// The number of days that items should be retained for once soft-deleted.
		soft_delete_retention_days?: number

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The Azure Active Directory tenant ID that should be used for authenticating
		// requests to the Key Vault.
		tenant_id!: string

		// The URI of the Key Vault, used for performing operations on keys and secrets.
		vault_uri?: string
	})

	#network_acls: close({
		// Which traffic can bypass the network rules.
		bypass!:         string
		default_action!: string

		// One or more IP Addresses, or CIDR Blocks which should be able to access the Key Vault.
		ip_rules?: [...string]

		// One or more Subnet IDs which should be able to access this Key Vault.
		virtual_network_subnet_ids?: [...string]
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
