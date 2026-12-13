package res

azurerm_spring_cloud_new_relic_application_performance_monitoring: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_spring_cloud_new_relic_application_performance_monitoring")
	close({
		timeouts?: #timeouts

		// Whether to enable the agent.
		agent_enabled?: bool

		// The application name used to report data to New Relic.
		app_name!: string

		// The port number to differentiate JVMs for the same app on the same machine.
		app_server_port?: number

		// Whether to enable plain text logging of all data sent to New Relic to the agent logfile.
		audit_mode_enabled?: bool

		// Whether to enable the reporting of data separately for each Web App.
		auto_app_naming_enabled?: bool

		// Whether to enable the component-based transaction naming.
		auto_transaction_naming_enabled?: bool

		// Whether to enable all instrumentation using an `@Trace` annotation. Disabling
		// this causes `@Trace` annotations to be ignored.
		custom_tracing_enabled?: bool

		// Whether the Spring Cloud Application Performance Monitoring resource for
		// Application Insights is enabled globally.
		globally_enabled?: bool
		id?:               string

		// A mapping of labels to be added to the New Relic application.
		labels?: [string]: string

		// The license key associated with the New Relic account. This key binds your
		// agent's data to your account in New Relic service.
		license_key!: string

		// The name which should be used for this Spring Cloud Application Performance
		// Monitoring resource for New Relic.
		name!: string

		// The ID of the Spring Cloud Service.
		spring_cloud_service_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
