package res

azurerm_mssql_server_security_alert_policy: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_mssql_server_security_alert_policy")
	close({
		timeouts?: #timeouts

		// An array of alerts that are disabled.
		disabled_alerts?: [...string]

		// Whether the alerts are sent to the account administrators.
		email_account_admins_enabled?: bool

		// An array of email addresses to which the alert is sent.
		email_addresses?: [...string]
		id?:              string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The number of days to keep the Threat Detection audit logs.
		retention_days?: number

		// The name of the MS SQL Server.
		server_name!: string

		// The state of the policy.
		state!: string

		// The primary access key of the Threat Detection audit logs blob storage endpoint.
		storage_account_access_key?: string

		// The blob storage endpoint that will hold all Threat Detection audit logs
		// (e.g., `https://example.blob.core.windows.net`).
		storage_endpoint?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
