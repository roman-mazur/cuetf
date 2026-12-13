package res

import "list"

azurerm_fluid_relay_server: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_fluid_relay_server")
	close({
		customer_managed_key?: matchN(1, [#customer_managed_key, list.MaxItems(1) & [...#customer_managed_key]])
		identity?:             matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		timeouts?:             #timeouts

		// The Fluid tenantId for this server.
		frs_tenant_id?: string
		id?:            string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Fluid Relay Server.
		name!: string

		// An array of the Fluid Relay Orderer endpoints. This will be deprecated in
		// future version of Fluid Relay Server and will always be empty, [more
		// details](https://learn.microsoft.com/azure/azure-fluid-relay/concepts/version-compatibility).
		orderer_endpoints?: [...string]

		// The primary key for this server.
		primary_key?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The secondary key for this server.
		secondary_key?: string

		// An array of service endpoints for this Fluid Relay Server.
		service_endpoints?: [...string]

		// An array of storage endpoints for this Fluid Relay Server. This will be
		// deprecated in future version of Fluid Relay Server and will always be empty,
		// [more
		// details](https://learn.microsoft.com/azure/azure-fluid-relay/concepts/version-compatibility).
		storage_endpoints?: [...string]

		// SKU of the storage associated with the resource.
		storage_sku?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#customer_managed_key: close({
		// The Key Vault Key ID that will be used to encrypt the Fluid Relay Server.
		key_vault_key_id!: string

		// The User Assigned Managed Identity ID to be used for accessing the Customer
		// Managed Key for encryption.
		user_assigned_identity_id!: string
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
