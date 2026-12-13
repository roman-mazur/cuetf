package res

azurerm_synapse_workspace_extended_auditing_policy: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_synapse_workspace_extended_auditing_policy")
	close({
		timeouts?: #timeouts
		id?:       string

		// Whether to enable audit events to Azure Monitor. To enable server audit
		// events to Azure Monitor, enable its master database audit events to Azure
		// Monitor.
		log_monitoring_enabled?: bool

		// The number of days to retain logs for in the Storage Account.
		retention_in_days?: number

		// The access key to use for the auditing Storage Account.
		storage_account_access_key?: string

		// Whether `storage_account_access_key` is the Storage Account's secondary key.
		storage_account_access_key_is_secondary?: bool

		// The blob storage endpoint (e.g. <https://example.blob.core.windows.net>).
		// This blob storage will hold all extended auditing logs.
		storage_endpoint?: string

		// The ID of the Synapse Workspace to set the extended auditing policy.
		synapse_workspace_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
