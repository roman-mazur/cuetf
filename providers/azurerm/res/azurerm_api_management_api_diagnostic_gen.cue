package res

import "list"

azurerm_api_management_api_diagnostic: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_api_management_api_diagnostic")
	close({
		backend_request?:   matchN(1, [#backend_request, list.MaxItems(1) & [...#backend_request]])
		backend_response?:  matchN(1, [#backend_response, list.MaxItems(1) & [...#backend_response]])
		frontend_request?:  matchN(1, [#frontend_request, list.MaxItems(1) & [...#frontend_request]])
		frontend_response?: matchN(1, [#frontend_response, list.MaxItems(1) & [...#frontend_response]])
		timeouts?:          #timeouts

		// Always log errors. Send telemetry if there is an erroneous condition,
		// regardless of sampling settings.
		always_log_errors?: bool

		// The ID (name) of the Diagnostics Logger.
		api_management_logger_id!: string
		api_management_name!:      string

		// The name of the API on which to configure the Diagnostics Logs.
		api_name!: string

		// The HTTP Correlation Protocol to use.
		http_correlation_protocol?: string

		// Identifier of the Diagnostics Logs.
		identifier!: string
		id?:         string

		// Log client IP address.
		log_client_ip?: bool

		// Whether custom metrics emitted via the `emit-metric` policy are sent to Application Insights.
		metrics_enabled?: bool

		// The format of the Operation Name for Application Insights telemetries.
		operation_name_format?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// Sampling (%). For high traffic APIs, read this
		// [documentation](https://learn.microsoft.com/azure/api-management/api-management-howto-app-insights#performance-implications-and-log-sampling)
		// to understand performance implications and log sampling.
		sampling_percentage?: number

		// Logging verbosity.
		verbosity?: string
	})

	#backend_request: close({
		data_masking?: matchN(1, [
			_#defs."/$defs/backend_request/$defs/data_masking",
			list.MaxItems(1) & [..._#defs."/$defs/backend_request/$defs/data_masking"],
		])

		// Number of payload bytes to log (up to 8192).
		body_bytes?: number

		// A list of headers to log.
		headers_to_log?: [...string]
	})

	#backend_response: close({
		data_masking?: matchN(1, [
			_#defs."/$defs/backend_response/$defs/data_masking",
			list.MaxItems(1) & [..._#defs."/$defs/backend_response/$defs/data_masking"],
		])

		// Number of payload bytes to log (up to 8192).
		body_bytes?: number

		// A list of headers to log.
		headers_to_log?: [...string]
	})

	#frontend_request: close({
		data_masking?: matchN(1, [
			_#defs."/$defs/frontend_request/$defs/data_masking",
			list.MaxItems(1) & [..._#defs."/$defs/frontend_request/$defs/data_masking"],
		])

		// Number of payload bytes to log (up to 8192).
		body_bytes?: number

		// A list of headers to log.
		headers_to_log?: [...string]
	})

	#frontend_response: close({
		data_masking?: matchN(1, [
			_#defs."/$defs/frontend_response/$defs/data_masking",
			list.MaxItems(1) & [..._#defs."/$defs/frontend_response/$defs/data_masking"],
		])

		// Number of payload bytes to log (up to 8192).
		body_bytes?: number

		// A list of headers to log.
		headers_to_log?: [...string]
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/backend_request/$defs/data_masking": close({
		headers?: matchN(1, [
			_#defs."/$defs/backend_request/$defs/data_masking/$defs/headers",
			[..._#defs."/$defs/backend_request/$defs/data_masking/$defs/headers"],
		])
		query_params?: matchN(1, [
			_#defs."/$defs/backend_request/$defs/data_masking/$defs/query_params",
			[..._#defs."/$defs/backend_request/$defs/data_masking/$defs/query_params"],
		])
	})

	_#defs: "/$defs/backend_request/$defs/data_masking/$defs/headers": close({
		// The data masking mode.
		mode!: string

		// The name of the header or the query parameter to mask.
		value!: string
	})

	_#defs: "/$defs/backend_request/$defs/data_masking/$defs/query_params": close({
		// The data masking mode.
		mode!: string

		// The name of the header or the query parameter to mask.
		value!: string
	})

	_#defs: "/$defs/backend_response/$defs/data_masking": close({
		headers?: matchN(1, [
			_#defs."/$defs/backend_response/$defs/data_masking/$defs/headers",
			[..._#defs."/$defs/backend_response/$defs/data_masking/$defs/headers"],
		])
		query_params?: matchN(1, [
			_#defs."/$defs/backend_response/$defs/data_masking/$defs/query_params",
			[..._#defs."/$defs/backend_response/$defs/data_masking/$defs/query_params"],
		])
	})

	_#defs: "/$defs/backend_response/$defs/data_masking/$defs/headers": close({
		// The data masking mode.
		mode!: string

		// The name of the header or the query parameter to mask.
		value!: string
	})

	_#defs: "/$defs/backend_response/$defs/data_masking/$defs/query_params": close({
		// The data masking mode.
		mode!: string

		// The name of the header or the query parameter to mask.
		value!: string
	})

	_#defs: "/$defs/frontend_request/$defs/data_masking": close({
		headers?: matchN(1, [
			_#defs."/$defs/frontend_request/$defs/data_masking/$defs/headers",
			[..._#defs."/$defs/frontend_request/$defs/data_masking/$defs/headers"],
		])
		query_params?: matchN(1, [
			_#defs."/$defs/frontend_request/$defs/data_masking/$defs/query_params",
			[..._#defs."/$defs/frontend_request/$defs/data_masking/$defs/query_params"],
		])
	})

	_#defs: "/$defs/frontend_request/$defs/data_masking/$defs/headers": close({
		// The data masking mode.
		mode!: string

		// The name of the header or the query parameter to mask.
		value!: string
	})

	_#defs: "/$defs/frontend_request/$defs/data_masking/$defs/query_params": close({
		// The data masking mode.
		mode!: string

		// The name of the header or the query parameter to mask.
		value!: string
	})

	_#defs: "/$defs/frontend_response/$defs/data_masking": close({
		headers?: matchN(1, [
			_#defs."/$defs/frontend_response/$defs/data_masking/$defs/headers",
			[..._#defs."/$defs/frontend_response/$defs/data_masking/$defs/headers"],
		])
		query_params?: matchN(1, [
			_#defs."/$defs/frontend_response/$defs/data_masking/$defs/query_params",
			[..._#defs."/$defs/frontend_response/$defs/data_masking/$defs/query_params"],
		])
	})

	_#defs: "/$defs/frontend_response/$defs/data_masking/$defs/headers": close({
		// The data masking mode.
		mode!: string

		// The name of the header or the query parameter to mask.
		value!: string
	})

	_#defs: "/$defs/frontend_response/$defs/data_masking/$defs/query_params": close({
		// The data masking mode.
		mode!: string

		// The name of the header or the query parameter to mask.
		value!: string
	})
}
