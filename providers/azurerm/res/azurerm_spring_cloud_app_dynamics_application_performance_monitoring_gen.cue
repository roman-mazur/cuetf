package res

azurerm_spring_cloud_app_dynamics_application_performance_monitoring: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_spring_cloud_app_dynamics_application_performance_monitoring")
	close({
		timeouts?: #timeouts

		// The account access key used to authenticate with the Controller.
		agent_account_access_key!: string

		// The account name of the App Dynamics account.
		agent_account_name!: string

		// The name of the logical business application that this JVM node belongs to.
		agent_application_name?: string

		// The name of the node, where JVMs are dynamically created.
		agent_node_name?: string

		// The name of the tier that this JVM node belongs to.
		agent_tier_name?: string

		// The unique host ID which is used to Logically partition a single physical
		// host or Virtual Machine such that it appears to the Controller that the
		// application is running on different machines.
		agent_unique_host_id?: string

		// The hostname or the IP address of the AppDynamics Controller.
		controller_host_name!: string

		// The HTTP(S) port of the AppDynamics Controller. This is the port used to
		// access the AppDynamics browser-based user interface.
		controller_port?: number

		// Whether to use SSL (HTTPS) to connect to the AppDynamics Controller.
		controller_ssl_enabled?: bool

		// Whether the Spring Cloud Application Performance Monitoring resource for
		// Application Insights is enabled globally.
		globally_enabled?: bool
		id?:               string

		// The name which should be used for this Spring Cloud Application Performance
		// Monitoring resource for App Dynamics.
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
