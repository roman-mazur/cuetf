package res

import "list"

azurerm_synapse_sql_pool: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_synapse_sql_pool")
	close({
		restore?:  matchN(1, [#restore, list.MaxItems(1) & [...#restore]])
		timeouts?: #timeouts

		// The name of the collation to use with this pool, only applicable when
		// `create_mode` is set to `Default`. Azure default is
		// `SQL_LATIN1_GENERAL_CP1_CI_AS`.
		collation?: string

		// How to create the SQL Pool.
		create_mode?: string

		// Whether transparent data encryption is enabled.
		data_encrypted?: bool

		// Whether geo-backup policy is enabled.
		geo_backup_policy_enabled?: bool
		id?:                        string

		// The name which should be used for this Synapse SQL Pool.
		name!: string

		// The ID of the Synapse SQL Pool or SQL Database which is to back up, only
		// applicable when `create_mode` is set to `Recovery`.
		recovery_database_id?: string

		// The SKU Name for this Synapse SQL Pool.
		sku_name!: string

		// The Storage Account type that will be used to store backups for this Synapse SQL Pool.
		storage_account_type!: string

		// The ID of the Synapse Workspace within which this SQL Pool should be created.
		synapse_workspace_id!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#restore: close({
		// The Snapshot time to restore formatted as an RFC3339 date string.
		point_in_time!: string

		// The ID of the Synapse SQL Pool or SQL Database which is to restore.
		source_database_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
