package res

azurerm_synapse_workspace_security_alert_policy: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_synapse_workspace_security_alert_policy")
	close({
		timeouts?: #timeouts

		// An array of alerts that are disabled.
		disabled_alerts?: [...string]

		// Boolean flag which specifies if the alert is sent to the account administrators.
		email_account_admins_enabled?: bool

		// An array of email addresses to which the alert is sent.
		email_addresses?: [...string]
		id?:              string

		// The state of the policy, whether it is enabled or disabled or a policy has
		// not been applied yet on the specific workspace.
		policy_state!: string

		// The number of days to keep in the Threat Detection audit logs.
		retention_days?: number

		// The identifier key of the Threat Detection audit Storage Account.
		storage_account_access_key?: string

		// The blob storage endpoint (e.g. <https://example.blob.core.windows.net>).
		// This blob storage will hold all Threat Detection audit logs.
		storage_endpoint?: string

		// The ID of the Synapse Workspace.
		synapse_workspace_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
