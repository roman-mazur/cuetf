package data

azurerm_key_vault: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_key_vault")
	close({
		timeouts?: #timeouts
		access_policy?: [...close({
			application_id?:          string
			certificate_permissions?: [...string]
			key_permissions?:         [...string]
			object_id?:               string
			secret_permissions?:      [...string]
			storage_permissions?:     [...string]
			tenant_id?:               string
		})]

		// Whether Azure Virtual Machines can retrieve certificates stored as secrets from the Key Vault.
		enabled_for_deployment?: bool

		// Whether Azure Disk Encryption can retrieve secrets from the Key Vault.
		enabled_for_disk_encryption?: bool

		// Whether Azure Resource Manager can retrieve secrets from the Key Vault.
		enabled_for_template_deployment?: bool

		// The Azure Region in which the resource exists.
		location?: string
		id?:       string

		// The name of the Key Vault.
		name!: string

		// Whether public network access is enabled on this Key Vault.
		public_network_access_enabled?: bool

		// Whether purge protection is enabled on this Key Vault.
		purge_protection_enabled?: bool
		network_acls?: [...close({
			bypass?:                     string
			default_action?:             string
			ip_rules?:                   [...string]
			virtual_network_subnet_ids?: [...string]
		})]

		// Whether Role Based Access Control (RBAC) for authorization of data actions is
		// enabled on this Key Vault.
		rbac_authorization_enabled?: bool

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The Name of the SKU used for this Key Vault.
		sku_name?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// The Azure Active Directory Tenant ID used for authenticating requests to the Key Vault.
		tenant_id?: string

		// The URI of the vault for performing operations on keys and secrets.
		vault_uri?: string
	})

	#timeouts: close({read?: string})
}
