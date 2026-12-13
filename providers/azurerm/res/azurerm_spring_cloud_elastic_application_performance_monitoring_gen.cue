package res

azurerm_spring_cloud_elastic_application_performance_monitoring: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_spring_cloud_elastic_application_performance_monitoring")
	close({
		timeouts?: #timeouts

		// A list of the packages which should be used to determine whether a stack
		// trace frame is an in-app frame or a library frame. This is a comma separated
		// list of package names.
		application_packages!: [...string]

		// Whether the Spring Cloud Application Performance Monitoring resource for
		// Application Insights is enabled globally.
		globally_enabled?: bool
		id?:               string

		// The name which should be used for this Spring Cloud Application Performance
		// Monitoring resource for Elastic.
		name!: string

		// The server URL. The URL must be fully qualified, including protocol (HTTP or HTTPS) and port.
		server_url!: string

		// The service name which is used to keep all the errors and transactions of
		// your service together and is the primary filter in the Elastic APM user
		// interface.
		service_name!: string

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
