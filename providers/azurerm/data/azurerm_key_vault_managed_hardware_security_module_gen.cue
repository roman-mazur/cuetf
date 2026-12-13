package data

azurerm_key_vault_managed_hardware_security_module: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_key_vault_managed_hardware_security_module")
	close({
		timeouts?:         #timeouts
		admin_object_ids?: [...string]

		// The Azure Region in which the resource exists.
		location?: string
		hsm_uri?:  string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string
		id?:                  string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
		name!:                       string
		purge_protection_enabled?:   bool
		sku_name?:                   string
		soft_delete_retention_days?: number
		tenant_id?:                  string
	})

	#timeouts: close({read?: string})
}
