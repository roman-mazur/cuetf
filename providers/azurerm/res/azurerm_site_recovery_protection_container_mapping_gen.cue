package res

import "list"

azurerm_site_recovery_protection_container_mapping: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_site_recovery_protection_container_mapping")
	close({
		automatic_update?: matchN(1, [#automatic_update, list.MaxItems(1) & [...#automatic_update]])
		timeouts?:         #timeouts
		id?:               string

		// The name of the protection container mapping.
		name!: string

		// Name of fabric that should contain the protection container to map.
		recovery_fabric_name!: string

		// ID of the policy to use for this mapping.
		recovery_replication_policy_id!: string

		// Name of the source protection container to map.
		recovery_source_protection_container_name!: string

		// ID of target protection container to map to.
		recovery_target_protection_container_id!: string

		// The name of the vault that should be updated.
		recovery_vault_name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string
	})

	#automatic_update: close({
		// The authentication type used for Automation Account.
		authentication_type?: string

		// The Automation Account ID which holds the automatic update runbook and
		// authenticates to Azure resources.
		automation_account_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
