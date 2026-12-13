package res

azurerm_oracle_exadata_infrastructure: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_oracle_exadata_infrastructure")
	close({
		maintenance_window?: matchN(1, [#maintenance_window, [...#maintenance_window]])
		timeouts?:           #timeouts

		// The number of compute servers for the Cloud Exadata Infrastructure.
		compute_count!: number

		// The email address used by Oracle to send notifications regarding databases and infrastructure.
		customer_contacts?: [...string]

		// The database server model type of the cloud Exadata infrastructure resource.
		database_server_type?: string

		// The user-friendly name for the Cloud Exadata Infrastructure resource. The
		// name does not need to be unique.
		display_name!: string
		id?:           string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Cloud Exadata Infrastructure.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The shape of the ODB@A infrastructure resource.
		shape!: string

		// The number of storage servers for the Cloud Exadata Infrastructure.
		storage_count!: number

		// The storage server model type of the cloud Exadata infrastructure resource.
		storage_server_type?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// A set of availability zones to deploy to.
		zones?: [...string]
	})

	#maintenance_window: close({
		// Days during the week when maintenance should be performed.
		days_of_week?: [...string]

		// The window of hours during the day when maintenance should be performed. The
		// window is a 4 hour slot.
		hours_of_day?: [...number]

		// Lead time window allows user to set a lead time to prepare for a down time.
		// The lead time is in weeks.
		lead_time_in_weeks?: number

		// Months during the year when maintenance should be performed.
		months?: [...string]

		// Cloud Exadata Infrastructure node patching method, either `ROLLING` or
		// `NONROLLING`. IMPORTANT: Non-rolling infrastructure patching involves system
		// down time. See [Oracle-Managed Infrastructure Maintenance
		// Updates](https://docs.cloud.oracle.com/iaas/Content/Database/Concepts/examaintenance.htm#Oracle)
		// for more information.
		patching_mode?: string

		// The maintenance window scheduling preference.
		preference?: string

		// Weeks during the month when maintenance should be performed. Weeks start on
		// the 1st, 8th, 15th, and 22nd days of the month, and have a duration of 7
		// days. Weeks start and end based on calendar dates, not days of the week. For
		// example, to allow maintenance during the 2nd week of the month (from the 8th
		// day to the 14th day of the month), use the value 2. Maintenance cannot be
		// scheduled for the fifth week of months that contain more than 28 days. This
		// parameter works in conjunction with the daysOfWeek and hoursOfDay parameters
		// to allow you to specify specific days of the week and hours that maintenance
		// will be performed.
		weeks_of_month?: [...number]
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
