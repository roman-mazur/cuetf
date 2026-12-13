package res

azurerm_application_insights_web_test: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_application_insights_web_test")
	close({
		timeouts?: #timeouts

		// The ID of the Application Insights component on which the WebTest operates.
		application_insights_id!: string

		// An XML configuration specification for a WebTest ([see here for more
		// information](https://learn.microsoft.com/rest/api/application-insights/webtests/createorupdate/)).
		configuration!: string

		// Purpose/user defined descriptive test for this WebTest.
		description?: string

		// Whether the test is actively monitored.
		enabled?: bool

		// Interval in seconds between test runs for this WebTest.
		frequency?: number

		// A list of where to physically run the tests from to give global coverage for
		// accessibility of your application.
		geo_locations!: [...string]
		id?:            string

		// The kind of web test that this web test watches. Choices are `ping` and `multistep`.
		kind!: string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Application Insights WebTest.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// Allow for retries should this WebTest fail.
		retry_enabled?: bool

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
		synthetic_monitor_id?: string

		// Seconds until this WebTest will timeout and fail.
		timeout?: number
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
