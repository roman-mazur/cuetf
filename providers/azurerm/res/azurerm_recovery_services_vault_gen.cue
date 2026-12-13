package res

import "list"

azurerm_recovery_services_vault: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_recovery_services_vault")
	close({
		encryption?: matchN(1, [#encryption, list.MaxItems(1) & [...#encryption]])
		identity?:   matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		monitoring?: matchN(1, [#monitoring, list.MaxItems(1) & [...#monitoring]])
		timeouts?:   #timeouts

		// Whether to enable the Classic experience for VMware replication. If set to
		// `false` VMware machines will be protected using the new stateless ASR
		// replication appliance.
		classic_vmware_replication_enabled?: bool

		// Whether cross region restore is enabled for this Vault. Can only be `true`,
		// when `storage_mode_type` is `GeoRedundant`.
		cross_region_restore_enabled?: bool
		id?:                           string

		// Immutability Settings of vault.
		immutability?: string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Recovery Services Vault. Recovery Service Vault name must be
		// 2 - 50 characters long, start with a letter, contain only letters, numbers
		// and hyphens.
		name!: string

		// Whether it is enabled to access the vault from public networks.
		public_network_access_enabled?: bool

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// Sets the vault's SKU.
		sku!: string

		// The storage type of the Recovery Services Vault.
		storage_mode_type?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#encryption: close({
		// Enabling/Disabling the Double Encryption state.
		infrastructure_encryption_enabled!: bool

		// The Key Vault Key ID used to encrypt this vault. Key managed by Vault Managed
		// Hardware Security Module is also supported.
		key_id!: string

		// Indicate that System Assigned Identity should be used.
		use_system_assigned_identity?: bool

		// The User Assigned Identity ID to be used.
		user_assigned_identity_id?: string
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

	#monitoring: close({
		// Enabling/Disabling built-in Azure Monitor alerts for all failover issues.
		alerts_for_all_failover_issues_enabled?: bool

		// Enabling/Disabling built-in Azure Monitor alerts for security scenarios and
		// job failure scenarios.
		alerts_for_all_job_failures_enabled?: bool

		// Enabling/Disabling built-in Azure Monitor alerts for all replication issues.
		alerts_for_all_replication_issues_enabled?: bool

		// Enabling/Disabling alerts from the older (classic alerts) solution. More
		// details could be found
		// [here](https://learn.microsoft.com/azure/backup/monitoring-and-alerts-overview).
		alerts_for_critical_operation_failures_enabled?: bool

		// Enabling/Disabling email notifications for Site Recovery (classic alerts) solution.
		email_notifications_for_site_recovery_enabled?: bool
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
