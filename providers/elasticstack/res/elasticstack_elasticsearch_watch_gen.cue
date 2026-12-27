package res

elasticstack_elasticsearch_watch: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/elasticstack_elasticsearch_watch")
	close({
		elasticsearch_connection?: matchN(1, [#elasticsearch_connection, [...#elasticsearch_connection]])

		// The list of actions that will be run if the condition matches.
		// Elasticsearch-injected search-request defaults (`rest_total_hits_as_int`,
		// `search_type`, `indices`), script `lang`, logging-action `level`, and the
		// `lang` and `options.content_type` of a webhook action or `http` input
		// request `body` given as an object with a `source`, do not need to be set
		// explicitly and will not cause spurious diffs.
		actions?: string
		timeouts?: close({
			// A string that can be [parsed as a
			// duration](https://pkg.go.dev/time#ParseDuration) consisting of numbers and
			// unit suffixes, such as "30s" or "2h45m". Valid time units are "s" (seconds),
			// "m" (minutes), "h" (hours).
			create?: string

			// A string that can be [parsed as a
			// duration](https://pkg.go.dev/time#ParseDuration) consisting of numbers and
			// unit suffixes, such as "30s" or "2h45m". Valid time units are "s" (seconds),
			// "m" (minutes), "h" (hours). Setting a timeout for a Delete operation is only
			// applicable if changes are saved into state before the destroy operation
			// occurs.
			delete?: string

			// A string that can be [parsed as a
			// duration](https://pkg.go.dev/time#ParseDuration) consisting of numbers and
			// unit suffixes, such as "30s" or "2h45m". Valid time units are "s" (seconds),
			// "m" (minutes), "h" (hours). Read operations occur during any refresh or
			// planning operation when refresh is enabled.
			read?: string

			// A string that can be [parsed as a
			// duration](https://pkg.go.dev/time#ParseDuration) consisting of numbers and
			// unit suffixes, such as "30s" or "2h45m". Valid time units are "s" (seconds),
			// "m" (minutes), "h" (hours).
			update?: string
		})

		// Defines whether the watch is active or inactive by default. The default value
		// is true, which means the watch is active by default.
		active?: bool

		// The condition that defines if the actions should be run.
		// Elasticsearch-injected search-request defaults (`rest_total_hits_as_int`,
		// `search_type`, `indices`), script `lang`, logging-action `level`, and the
		// `lang` and `options.content_type` of a webhook action or `http` input
		// request `body` given as an object with a `source`, do not need to be set
		// explicitly and will not cause spurious diffs.
		condition?: string

		// Internal identifier of the resource.
		id?: string

		// The input that defines the input that loads the data for the watch.
		// Elasticsearch-injected search-request defaults (`rest_total_hits_as_int`,
		// `search_type`, `indices`), script `lang`, logging-action `level`, and the
		// `lang` and `options.content_type` of a webhook action or `http` input
		// request `body` given as an object with a `source`, do not need to be set
		// explicitly and will not cause spurious diffs.
		input?: string

		// Metadata json that will be copied into the history entries.
		metadata?: string

		// Minimum time in milliseconds between actions being run. Defaults to 5000.
		throttle_period_in_millis?: number

		// Processes the watch payload to prepare it for the watch actions.
		// Elasticsearch-injected search-request defaults (`rest_total_hits_as_int`,
		// `search_type`, `indices`), script `lang`, logging-action `level`, and the
		// `lang` and `options.content_type` of a webhook action or `http` input
		// request `body` given as an object with a `source`, do not need to be set
		// explicitly and will not cause spurious diffs.
		transform?: string

		// The trigger that defines when the watch should run.
		trigger!: string

		// Identifier for the watch.
		watch_id!: string
	})

	#elasticsearch_connection: close({
		// API Key to use for authentication to Elasticsearch
		api_key?: string

		// Bearer Token to use for authentication to Elasticsearch
		bearer_token?: string

		// PEM-encoded custom Certificate Authority certificate
		ca_data?: string

		// Path to a custom Certificate Authority certificate
		ca_file?: string

		// SHA-256 hex fingerprint (64 hexadecimal characters, no colons or separators)
		// of the server TLS certificate used to pin the connection instead of a full
		// CA chain
		ca_fingerprint?: string

		// PEM encoded certificate for client auth
		cert_data?: string

		// Path to a file containing the PEM encoded certificate for client auth
		cert_file?: string

		// A list of endpoints where the terraform provider will point to, this must
		// include the http(s) schema and port number.
		endpoints?: [...string]

		// ES Client Authentication field to be used with the JWT token
		es_client_authentication?: string

		// A list of headers to be sent with each request to Elasticsearch.
		headers?: [string]: string

		// Disable TLS certificate validation
		insecure?: bool

		// PEM encoded private key for client auth
		key_data?: string

		// Path to a file containing the PEM encoded private key for client auth
		key_file?: string

		// Password to use for API authentication to Elasticsearch.
		password?: string

		// Username to use for API authentication to Elasticsearch.
		username?: string
	})
}
