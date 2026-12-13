package res

import "list"

azurerm_key_vault_managed_hardware_security_module: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_key_vault_managed_hardware_security_module")
	close({
		network_acls?:     matchN(1, [#network_acls, list.MaxItems(1) & [...#network_acls]])
		timeouts?:         #timeouts
		admin_object_ids!: [...string]

		// The Azure Region in which to provision the resource.
		location!: string
		hsm_uri?:  string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string
		id?:                  string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
		name!:                                      string
		public_network_access_enabled?:             bool
		purge_protection_enabled?:                  bool
		security_domain_encrypted_data?:            string
		security_domain_key_vault_certificate_ids?: [...string]
		security_domain_quorum?:                    number
		sku_name!:                                  string
		soft_delete_retention_days?:                number
		tenant_id!:                                 string
	})

	#network_acls: close({
		bypass!:         string
		default_action!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
