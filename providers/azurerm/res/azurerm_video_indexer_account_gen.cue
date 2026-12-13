package res

import "list"

azurerm_video_indexer_account: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_video_indexer_account")
	close({
		identity!: matchN(1, [#identity, list.MaxItems(1) & list.MinItems(1) & [...#identity]])
		storage!:  matchN(1, [#storage, list.MaxItems(1) & list.MinItems(1) & [...#storage]])
		timeouts?: #timeouts
		id?:       string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Video Indexer Account.
		name!: string

		// The public network access for the Video Indexer Account.
		public_network_access?: string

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

	#storage: close({
		// The ID of the Storage Account to be associated with the Video Indexer Account.
		storage_account_id!: string

		// The reference to the User Assigned Identity to use to access the Storage Account.
		user_assigned_identity_id?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
