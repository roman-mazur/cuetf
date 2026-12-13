package res

azurerm_datadog_monitor_sso_configuration: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_datadog_monitor_sso_configuration")
	close({
		timeouts?: #timeouts

		// The Datadog Monitor ID which should be used for this Datadog Monitor SSO Configuration.
		datadog_monitor_id!: string

		// The application ID to perform SSO operation.
		enterprise_application_id!: string
		id?:                        string

		// The SingleSignOn URL to login to Datadog org.
		login_url?: string

		// The name of the SingleSignOn configuration.
		name?: string

		// The state of SingleSignOn configuration.
		single_sign_on!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
