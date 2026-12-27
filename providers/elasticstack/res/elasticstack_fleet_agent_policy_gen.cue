package res

elasticstack_fleet_agent_policy: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/elasticstack_fleet_agent_policy")
	close({
		// The identifier for the Fleet server host.
		fleet_server_host_id?: string

		// Determines the format of the host.name field in events. Can be 'hostname'
		// (short hostname, e.g., 'myhost') or 'fqdn' (fully qualified domain name,
		// e.g., 'myhost.example.com'). Defaults to 'hostname'.
		host_name_format?: string

		// The ID of this resource.
		id?: string

		// The inactivity timeout for the agent policy. If an agent does not report
		// within this time period, it will be considered inactive. Supports duration
		// strings (e.g., '30s', '2m', '1h').
		inactivity_timeout?: string

		// Enable tamper protection for this agent policy (Fleet API `is_protected`).
		// When true, agents use uninstall tokens. Requires Elastic Stack 8.10.0 or
		// later.
		is_protected?:      bool
		kibana_connection?: matchN(1, [#kibana_connection, [...#kibana_connection]])

		// Advanced monitoring options for the agent policy. Includes HTTP monitoring
		// endpoint configuration and diagnostic settings.
		advanced_monitoring_options?: close({
			// Diagnostic settings for rate limiting and file upload behavior.
			diagnostics?: close({
				// Diagnostic file upload retry configuration.
				file_uploader?: close({
					// Maximum backoff duration between retry attempts (e.g., '1m', '30s').
					backoff_duration?: string

					// Initial duration before the first retry attempt (e.g., '1s', '500ms').
					init_duration?: string

					// Maximum number of retry attempts for file uploads.
					max_retries?: number
				})

				// Rate limiting configuration for diagnostics requests from Fleet.
				rate_limits?: close({
					// Rate limiting burst count for diagnostics requests.
					burst?: number

					// Rate limiting interval for diagnostics requests (e.g., '1m', '30s').
					interval?: string
				})
			})

			// HTTP monitoring endpoint configuration for agent health checks and liveness probes.
			http_monitoring_endpoint?: close({
				// Enable monitoring buffer for the HTTP endpoint.
				buffer_enabled?: bool

				// Enable the HTTP monitoring endpoint. When enabled, exposes a /liveness
				// endpoint for health checks.
				enabled?: bool

				// Host for the HTTP monitoring endpoint.
				host?: string

				// Port for the HTTP monitoring endpoint.
				port?: number

				// Enable /debug/pprof/* profiling endpoints. Warning: enabling this may pose a
				// security risk if the monitoring endpoint is accessible over a network.
				pprof_enabled?: bool
			})
		})

		// The identifier for the data output.
		data_output_id?: string

		// Advanced agent settings for logging, resource limits, and downloads. These
		// settings configure the behavior of Elastic Agents enrolled in this policy.
		advanced_settings?: close({
			// Target directory for downloading agent updates.
			download_target_directory?: string

			// Timeout for downloading agent updates (e.g., '2h', '30m').
			download_timeout?: string

			// Disable policy change acknowledgements from agents (maps to
			// `agent_features_disable_policy_change_acks_enabled`). Requires Elastic Stack
			// 9.4.0 or above.
			features_disable_policy_change_acks_enabled?: bool

			// Include the agent's tags in events it sends (maps to
			// `agent_features_include_tags_in_events_enabled`). Requires Elastic Stack
			// 9.6.0 or above.
			features_include_tags_in_events_enabled?: bool

			// Maximum number of CPUs that the agent can use (GOMAXPROCS). Set to 0 to use all available CPUs.
			go_max_procs?: number

			// Advanced internal agent settings as free-form YAML (maps to
			// `agent_internal`). Kibana provides no stability guarantee for the keys
			// accepted here. Requires Elastic Stack 9.3.0 or above.
			internal?: string

			// Interval for log file rotation (e.g., '30s', '1m', '1h').
			logging_files_interval?: string

			// Number of rotated log files to keep.
			logging_files_keepfiles?: number

			// Rotate log files when they reach this size in bytes.
			logging_files_rotateeverybytes?: number

			// Logging level for the agent. Valid values: debug, info, warning, error.
			logging_level?: string

			// Period for logging agent metrics (e.g., '30s', '1m').
			logging_metrics_period?: string

			// Enable logging to files.
			logging_to_files?: bool

			// Experimental runtime monitoring mode. Valid values: '' (empty string to
			// disable), 'process', 'otel'.
			monitoring_runtime_experimental?: string
		})

		// The description of the agent policy.
		description?: string

		// User-defined tags. Keyed by tag name; each entry must set exactly one of
		// `string_value` or `number_value`.
		global_data_tags?: [string]: close({
			// Number value for the tag. If this is set, `string_value` must not be defined.
			number_value?: number

			// String value for the tag. If this is set, `number_value` must not be defined.
			string_value?: string
		})

		// The identifier for the Elastic Agent binary download server.
		download_source_id?: string

		// Enable collection of agent logs.
		monitor_logs?: bool

		// Enable collection of agent metrics.
		monitor_metrics?: bool

		// The identifier for monitoring output.
		monitoring_output_id?: string

		// The name of the agent policy.
		name!: string

		// The namespace of the agent policy.
		namespace!: string

		// Unique identifier of the agent policy. When omitted, Fleet auto-generates a
		// UUID. When set, the value must be 1-255 characters and must not contain path
		// separators (`"/"`), traversal sequences (`".."`), or reserved keys
		// (`"__proto__"`, `"constructor"`, `"prototype"`). Invalid explicit values
		// fail at plan time.
		policy_id?: string

		// Map of agent versions to target percentages for automatic upgrade. The key is
		// the target version and the value is the percentage of agents to upgrade to
		// that version.
		required_versions?: [string]: number

		// Set to true if you do not wish the agent policy to be deleted at destroy
		// time, and instead just remove the agent policy from the Terraform state.
		skip_destroy?: bool

		// The Kibana space IDs that this agent policy should be available in. When not
		// specified, defaults to ["default"]. Note: The order of space IDs does not
		// matter as this is a set.
		space_ids?: [...string]

		// Set to true to enable agentless data collection.
		supports_agentless?: bool

		// Enable collection of system logs and metrics.
		sys_monitoring?: bool

		// The unenrollment timeout for the agent policy. If an agent is inactive for
		// this period, it will be automatically unenrolled. Supports duration strings
		// (e.g., '30s', '2m', '1h').
		unenrollment_timeout?: string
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
