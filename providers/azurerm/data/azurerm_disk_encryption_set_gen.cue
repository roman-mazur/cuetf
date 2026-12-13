package data

azurerm_disk_encryption_set: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_disk_encryption_set")
	close({
		timeouts?: #timeouts

		// Whether the Azure Disk Encryption Set Key is automatically rotated to latest version.
		auto_key_rotation_enabled?: bool
		id?:                        string

		// The URL for the Key Vault Key or Key Vault Secret that is currently being used by the service.
		key_vault_key_url?: string
		identity?: [...close({
			identity_ids?: [...string]
			principal_id?: string
			tenant_id?:    string
			type?:         string
		})]

		// The Azure Region in which the resource exists.
		location?: string

		// The name of the existing Disk Encryption Set.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
