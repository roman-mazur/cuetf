package res

import "list"

azurerm_mongo_cluster: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_mongo_cluster")
	close({
		customer_managed_key?: matchN(1, [#customer_managed_key, list.MaxItems(1) & [...#customer_managed_key]])
		identity?:             matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		restore?:              matchN(1, [#restore, list.MaxItems(1) & [...#restore]])
		timeouts?:             #timeouts

		// The Password associated with the `administrator_username` for the MongoDB Cluster.
		administrator_password?: string

		// The administrator username of the MongoDB Cluster.
		administrator_username?: string

		// A list of allowed authentication modes for the MongoDB Cluster.
		authentication_methods?: [...string]

		// The compute tier to assign to the MongoDB Cluster.
		compute_tier?: string
		connection_strings?: [...close({
			description?: string
			name?:        string
			value?:       string
		})]

		// Whether Cosmos DB network bypass is enabled for the MongoDB Cluster.
		cosmos_db_network_bypass_enabled?: bool

		// The creation mode for the MongoDB Cluster.
		create_mode?: string

		// Whether the Data API for the MongoDB Cluster is enabled.
		data_api_mode_enabled?: bool

		// The high availability mode for the MongoDB Cluster.
		high_availability_mode?: string

		// The Azure Region in which to provision the resource.
		location!: string
		id?:       string

		// The name which should be used for the MongoDB Cluster.
		name!: string

		// The preview features that can be enabled on the MongoDB Cluster.
		preview_features?: [...string]

		// The Public Network Access setting for the MongoDB Cluster.
		public_network_access?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The number of shards to provision on the MongoDB Cluster.
		shard_count?: number

		// The location of the source MongoDB Cluster.
		source_location?: string

		// The ID of the replication source MongoDB Cluster.
		source_server_id?: string

		// The size of the data disk space for the MongoDB Cluster.
		storage_size_in_gb?: number

		// The storage type for the MongoDB Cluster.
		storage_type?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The version for the MongoDB Cluster.
		version?: string
	})

	#customer_managed_key: close({
		// The ID of the Key Vault Key used for encryption. For example:
		// `https://example-vault-name.vault.azure.net/keys/example-key-name`.
		key_vault_key_id!: string

		// The ID of the User Assigned Identity that has access to the Key Vault Key.
		user_assigned_identity_id!: string
	})

	#identity: close({
		// A set of User Assigned Managed Identity IDs to assign to this resource.
		identity_ids!: [...string]

		// The type of Managed Service Identity to configure on this resource.
		type!: string
	})

	#restore: close({
		// The point in time (in UTC) to restore from, in ISO 8601 format (e.g., `2024-01-01T00:00:00Z`).
		point_in_time_utc!: string

		// The ID of the source MongoDB Cluster to restore from.
		source_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
