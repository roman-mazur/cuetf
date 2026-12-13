package res

azurerm_mssql_managed_instance_security_alert_policy: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_mssql_managed_instance_security_alert_policy")
	close({
		timeouts?: #timeouts

		// An array of alerts that are disabled.
		disabled_alerts?: [...string]

		// Boolean flag which specifies if the alert is sent to the account administrators.
		email_account_admins_enabled?: bool

		// An array of email addresses to which the alert is sent.
		email_addresses?: [...string]

		// The state of the Security Alert Policy, whether it is enabled or disabled.
		enabled?: bool
		id?:      string

		// The name of the MS SQL Managed Instance.
		managed_instance_name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The number of days to keep in the Threat Detection audit logs.
		retention_days?: number

		// The identifier key of the Threat Detection audit Storage Account. This is
		// mandatory when you use `storage_endpoint` to specify a Storage Account blob
		// endpoint.
		storage_account_access_key?: string

		// The blob storage endpoint (e.g. https://example.blob.core.windows.net). This
		// blob storage will hold all Threat Detection audit logs.
		storage_endpoint?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
