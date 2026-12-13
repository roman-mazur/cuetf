package res

azurerm_spring_cloud_dynatrace_application_performance_monitoring: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_spring_cloud_dynatrace_application_performance_monitoring")
	close({
		timeouts?: #timeouts

		// The API token of the Dynatrace environment.
		api_token?: string

		// The API URL of the Dynatrace environment.
		api_url?: string

		// The endpoint to connect to the Dynatrace environment.
		connection_point!: string

		// The Dynatrace environment ID.
		environment_id?: string

		// Whether the Spring Cloud Application Performance Monitoring resource for
		// Application Insights is enabled globally.
		globally_enabled?: bool
		id?:               string

		// The name which should be used for this Spring Cloud Application Performance
		// Monitoring resource for Dynatrace.
		name!: string

		// The ID of the Spring Cloud Service.
		spring_cloud_service_id!: string

		// The Dynatrace tenant.
		tenant!: string

		// The internal token that is used for authentication when OneAgent connects to
		// the Dynatrace cluster to send data.
		tenant_token!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
