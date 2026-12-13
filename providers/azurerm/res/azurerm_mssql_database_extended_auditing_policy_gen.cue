package res

azurerm_mssql_database_extended_auditing_policy: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_mssql_database_extended_auditing_policy")
	close({
		timeouts?: #timeouts

		// The blob storage endpoint (e.g. <https://example.blob.core.windows.net>).
		// This blob storage will hold all extended auditing logs.
		blob_storage_endpoint?: string

		// The ID of the SQL database to set the extended auditing policy.
		database_id!: string

		// Whether to enable the extended auditing policy.
		enabled?: bool
		id?:      string

		// Whether to enable audit events to Azure Monitor.
		log_monitoring_enabled?: bool

		// The number of days to retain logs for in the Storage Account.
		retention_in_days?: number

		// The access key to use for the auditing Storage Account.
		storage_account_access_key?: string

		// Whether the `storage_account_access_key` value is the storage's secondary key.
		storage_account_access_key_is_secondary?: bool
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
