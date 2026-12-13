package res

azurerm_mssql_server_microsoft_support_auditing_policy: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_mssql_server_microsoft_support_auditing_policy")
	close({
		timeouts?: #timeouts

		// The blob storage endpoint (e.g. https://example.blob.core.windows.net). This
		// blob storage will hold all Microsoft support auditing logs.
		blob_storage_endpoint?: string

		// Whether to enable the extended auditing policy.
		enabled?: bool
		id?:      string

		// Whether to enable audit events to Azure Monitor. To enable server audit
		// events to Azure Monitor, enable its main database audit events to Azure
		// Monitor.
		log_monitoring_enabled?: bool

		// The ID of the SQL Server to set the extended auditing policy.
		server_id!: string

		// The access key to use for the auditing Storage Account.
		storage_account_access_key?: string

		// The ID of the Subscription containing the Storage Account.
		storage_account_subscription_id?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
