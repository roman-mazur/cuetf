package res

import "list"

azurerm_data_protection_backup_vault: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_data_protection_backup_vault")
	close({
		identity?:                            matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		timeouts?:                            #timeouts
		alerts_for_all_job_failures_enabled?: bool

		// Whether to enable cross-region restore for the Backup Vault.
		cross_region_restore_enabled?: bool

		// The type of the data store.
		datastore_type!: string

		// The state of immutability for this Backup Vault.
		immutability?: string
		id?:           string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Backup Vault.
		name!: string

		// The backup storage redundancy.
		redundancy!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The soft delete retention duration for this Backup Vault.
		retention_duration_in_days?: number

		// The state of soft delete for this Backup Vault.
		soft_delete?: string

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
