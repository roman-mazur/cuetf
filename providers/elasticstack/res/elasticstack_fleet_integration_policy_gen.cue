package res

elasticstack_fleet_integration_policy: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/elasticstack_fleet_integration_policy")
	close({
		kibana_connection?: matchN(1, [#kibana_connection, [...#kibana_connection]])

		// Data streams the integration's Elasticsearch API key may write to in addition
		// to those the integration package declares. Set this when a custom ingest
		// pipeline uses a `reroute` processor whose destination lies outside the
		// package's own data streams; without it, rerouted documents are rejected with
		// a `security_exception`. In the Kibana UI this control appears as "Add a
		// reroute processor permission" under the policy's advanced options. Entries
		// may be exact data stream names (`metrics-elastic_agent.my_dataset-default`)
		// or patterns (`logs-custom-*`), and Kibana validates them against the space's
		// allowed namespace prefixes. Requires Elastic Stack 9.1.0 or above. To revoke
		// previously granted permissions, remove this attribute; an empty list is not
		// accepted.
		additional_datastreams_permissions?: [...string]

		// Integration inputs mapped by input ID.
		inputs?: [string]: close({
			// Agent condition expression to evaluate whether to apply this input.
			condition?: string

			// Input defaults.
			defaults?: close({
				// Stream-level defaults mapped by stream ID.
				streams?: [string]: close({
					// Default enabled state for the stream.
					enabled?: bool

					// Stream-level variable defaults as JSON.
					vars?: string
				})

				// Input-level variable defaults as JSON.
				vars?: string
			})

			// Enable the input.
			enabled?: bool

			// Input streams mapped by stream ID.
			streams?: [string]: close({
				// Agent condition expression to evaluate whether to apply this stream.
				condition?: string

				// Enable the stream.
				enabled?: bool

				// Stream-level variables as JSON.
				vars?: string
			})

			// Input-level variables as JSON.
			vars?: string
		})

		// ID of the agent policy.
		agent_policy_id?: string

		// List of agent policy IDs.
		agent_policy_ids?: [...string]

		// The description of the integration policy.
		description?: string

		// Force operations, such as creation and deletion, to occur.
		force?: bool

		// The ID of this resource.
		id?: string

		// The name of the integration package.
		integration_name!: string

		// The version of the integration package.
		integration_version!: string

		// The name of the integration policy.
		name!: string

		// The namespace of the integration policy.
		namespace!: string

		// The ID of the output to send data to. When not specified, the default output
		// of the agent policy will be used. When `output_id` is not configured it
		// stays null in state, so an output assigned outside Terraform is not reported
		// as drift. Removing `output_id` from the configuration only omits it from the
		// update request, and the result depends on the Elastic Stack version: 9.0 and
		// later keep the previously assigned output, while 8.x versions clear it on
		// the next update.
		output_id?: string

		// Unique identifier of the integration policy.
		policy_id?: string

		// The Kibana space IDs where this integration policy is available. When set,
		// must match the space_ids of the referenced agent policy. Note: The order of
		// space IDs does not matter as this is a set.
		space_ids?: [...string]

		// Integration-level variables as JSON. Variables vary depending on the integration package.
		//
		// The provider injects the '__tf_provider_context' property into this JSON
		// object. In most cases this field will be ignored when computing the
		// difference between the current and desired state. In some cases however,
		// this property may be shown in the Terraform plan. Any changes to the
		// '__tf_provider_context' property can be safely ignored. This property is
		// used internally by the provider, and you should not set this property within
		// your Terraform configuration.
		vars_json?: string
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
