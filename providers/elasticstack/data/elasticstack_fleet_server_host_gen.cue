package data

elasticstack_fleet_server_host: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/elasticstack_fleet_server_host")
	close({
		kibana_connection?: matchN(1, [#kibana_connection, [...#kibana_connection]])

		// Set to `true` to look up the default Fleet server host; `false` is not a
		// valid selector. When `host_id` or `name` is the selector, this reports
		// whether the matched host is the default one. Set exactly one of `host_id`,
		// `name` or `default`; the others are populated from the API response.
		default?: bool

		// TLS configuration Fleet Server presents to Elastic Agents. The private key is not exposed.
		ssl?: close({
			// The TLS certificate Fleet Server presents to Elastic Agents.
			certificate?: string

			// Certificate authorities used to validate Elastic Agent client certificates.
			certificate_authorities?: [...string]

			// Whether Fleet Server requests client certificates from Elastic Agents:
			// `none`, `optional` or `required`.
			client_auth?: string
		})

		// The identifier of the Fleet server host. Set exactly one of `host_id`, `name`
		// or `default`; the others are populated from the API response.
		host_id?: string

		// The URLs of the Fleet server host.
		hosts?: [...string]

		// The ID of this Fleet server host.
		id?: string

		// The name of the Fleet server host. Set exactly one of `host_id`, `name` or
		// `default`; the others are populated from the API response.
		name?: string

		// The ID of the Fleet proxy used by this Fleet server host.
		proxy_id?: string

		// The Kibana space the Fleet API request is sent through. Fleet server hosts
		// are shared by all spaces, so `space_id` does not filter the lookup. If
		// `space_id` is not provided, the default space is used.
		space_id?: string
	})

	#kibana_connection: close({
		// API Key to use for authentication to Kibana
		api_key?: string

		// Bearer Token to use for authentication to Kibana
		bearer_token?: string

		// A list of paths to CA certificates to validate the certificate presented by the Kibana server.
		ca_certs?: [...string]

		// A comma-separated list of endpoints where the terraform provider will point
		// to, this must include the http(s) schema and port number.
		endpoints?: [...string]

		// A map of headers to be sent with each request to Kibana. Custom header values
		// may appear in provider debug logs: Authorization is masked, but arbitrary
		// custom proxy-token headers are not generally redacted.
		headers?: [string]: string

		// Disable TLS certificate validation
		insecure?: bool

		// Password to use for API authentication to Kibana.
		password?: string

		// Username to use for API authentication to Kibana.
		username?: string
	})
}
