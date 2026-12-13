package res

azurerm_spring_cloud_application_insights_application_performance_monitoring: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_spring_cloud_application_insights_application_performance_monitoring")
	close({
		timeouts?: #timeouts

		// The instrumentation key used to push data to Application Insights.
		connection_string?: string

		// Whether the Spring Cloud Application Performance Monitoring resource for
		// Application Insights is enabled globally.
		globally_enabled?: bool
		id?:               string

		// The name which should be used for this Spring Cloud Application Performance
		// Monitoring resource for Application Insights.
		name!: string

		// The cloud role instance.
		role_instance?: string

		// The cloud role name used to label the component on the application map.
		role_name?: string

		// The percentage for fixed-percentage sampling.
		sampling_percentage?: number

		// The number of requests per second for the rate-limited sampling.
		sampling_requests_per_second?: number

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
