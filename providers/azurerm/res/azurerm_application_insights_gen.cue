package res

azurerm_application_insights: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_application_insights")
	close({
		timeouts?: #timeouts

		// The App ID associated with this Application Insights component.
		app_id?: string

		// The type of Application Insights to create. These values are case sensitive;
		// unmatched values are treated as _ASP.NET_ by Azure.
		application_type!: string

		// The Connection String for this Application Insights component.
		connection_string?: string

		// The Application Insights component daily data volume cap in GB.
		daily_data_cap_in_gb?: number

		// Whether a notification email will be sent when the daily data volume cap is met.
		daily_data_cap_notifications_enabled?: bool

		// Whether the Application Insights component should force users to create their
		// own Storage Account for profiling.
		force_customer_storage_for_profiler?: bool
		id?:                                  string

		// The Instrumentation Key for this Application Insights component.
		instrumentation_key?: string

		// Whether the Application Insights component should support ingestion over the Public Internet.
		internet_ingestion_enabled?: bool

		// Whether the Application Insights component should support querying over the Public Internet.
		internet_query_enabled?: bool

		// By default the real client IP is masked as `0.0.0.0` in the logs. Set this
		// argument to `false` to disable masking and log the real client IP.
		ip_masking_enabled?: bool

		// Whether Non-Azure AD based Auth is enabled.
		local_authentication_enabled?: bool

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Application Insights component.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The retention period in days.
		retention_in_days?: number

		// The percentage of the data produced by the monitored application that is
		// sampled for Application Insights telemetry.
		sampling_percentage?: number

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The ID of a Log Analytics Workspace resource.
		workspace_id?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
