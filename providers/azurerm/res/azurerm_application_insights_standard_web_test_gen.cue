package res

import "list"

azurerm_application_insights_standard_web_test: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_application_insights_standard_web_test")
	close({
		request!:          matchN(1, [#request, list.MaxItems(1) & list.MinItems(1) & [...#request]])
		timeouts?:         #timeouts
		validation_rules?: matchN(1, [#validation_rules, list.MaxItems(1) & [...#validation_rules]])

		// The ID of the Application Insights instance on which the WebTest operates.
		application_insights_id!: string

		// Purpose/user defined descriptive test for this WebTest.
		description?: string

		// Whether the WebTest should be enabled.
		enabled?: bool

		// Interval in seconds between test runs for this WebTest.
		frequency?: number

		// A list of where to physically run the tests from to give global coverage for
		// accessibility of your application.
		geo_locations!: [...string]
		id?:            string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Application Insights Standard WebTest.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// Whether the retry on WebTest failure should be enabled.
		retry_enabled?: bool

		// Unique ID of this WebTest. This is typically the same value as the Name field.
		synthetic_monitor_id?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// Seconds until this WebTest will timeout and fail.
		timeout?: number
	})

	#request: close({
		header?: matchN(1, [_#defs."/$defs/request/$defs/header", [..._#defs."/$defs/request/$defs/header"]])

		// The WebTest request body.
		body?: string

		// Whether the following of redirects should be enabled.
		follow_redirects_enabled?: bool

		// Which HTTP verb to use for the call.
		http_verb?: string

		// Whether the parsing of dependent requests should be enabled.
		parse_dependent_requests_enabled?: bool

		// The WebTest request URL.
		url!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	#validation_rules: close({
		content?: matchN(1, [
			_#defs."/$defs/validation_rules/$defs/content",
			list.MaxItems(1) & [..._#defs."/$defs/validation_rules/$defs/content"],
		])

		// The expected status code of the response.
		expected_status_code?: number

		// Whether status code of the response should be ignored.
		ignore_status_code?: bool

		// The number of days of SSL certificate validity remaining for the checked
		// endpoint. If the certificate has a shorter remaining lifetime left, the test
		// will fail.
		ssl_cert_remaining_lifetime?: number

		// Whether the SSL check should be enabled.
		ssl_check_enabled?: bool
	})

	_#defs: "/$defs/request/$defs/header": close({
		// The name which should be used for a header in the request.
		name!: string

		// The value which should be used for a header in the request.
		value!: string
	})

	_#defs: "/$defs/validation_rules/$defs/content": close({
		// A string value containing the content to match on.
		content_match!: string

		// Ignore the casing in the `content_match` value.
		ignore_case?: bool

		// If the content of `content_match` is found, pass the test. If set to `false`,
		// the WebTest is failing if the content of `content_match` is found.
		pass_if_text_found?: bool
	})
}
