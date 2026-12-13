package res

import "list"

azurerm_ai_foundry: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_ai_foundry")
	close({
		encryption?:              matchN(1, [#encryption, list.MaxItems(1) & [...#encryption]])
		identity!:                matchN(1, [#identity, list.MaxItems(1) & list.MinItems(1) & [...#identity]])
		managed_network?:         matchN(1, [#managed_network, list.MaxItems(1) & [...#managed_network]])
		timeouts?:                #timeouts
		application_insights_id?: string

		// The Azure Region in which to provision the resource.
		location!:              string
		container_registry_id?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string
		description?:         string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
		discovery_url?:                  string
		friendly_name?:                  string
		high_business_impact_enabled?:   bool
		id?:                             string
		key_vault_id!:                   string
		name!:                           string
		primary_user_assigned_identity?: string
		public_network_access?:          string
		storage_account_id!:             string
		workspace_id?:                   string
	})

	#encryption: close({
		key_id!: string

		// The ID of the Key Vault.
		key_vault_id!:              string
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

	#managed_network: close({isolation_mode?: string})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
