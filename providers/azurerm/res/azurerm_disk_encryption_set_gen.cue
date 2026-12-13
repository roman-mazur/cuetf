package res

import "list"

azurerm_disk_encryption_set: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_disk_encryption_set")
	close({
		identity!: matchN(1, [#identity, list.MaxItems(1) & list.MinItems(1) & [...#identity]])
		timeouts?: #timeouts

		// Boolean flag to specify whether Azure Disk Encryption Set automatically
		// rotates the encryption Key to latest version.
		auto_key_rotation_enabled?: bool

		// The type of key used to encrypt the data of the disk.
		encryption_type?: string

		// Multi-tenant application client ID to access Key Vault in a different tenant.
		federated_client_id?: string
		id?:                  string

		// The URL to a Key Vault Key (either from a Key Vault Key, or the Key URL for
		// the Key Vault Secret).
		key_vault_key_id!: string

		// The URL for the Key Vault Key or Key Vault Secret that is currently being used by the service.
		key_vault_key_url?: string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Disk Encryption Set.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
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

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
