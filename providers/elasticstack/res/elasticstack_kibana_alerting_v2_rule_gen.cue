package res

elasticstack_kibana_alerting_v2_rule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/elasticstack_kibana_alerting_v2_rule")
	close({
		kibana_connection?: matchN(1, [#kibana_connection, [...#kibana_connection]])

		// Objects attached to the rule, such as a runbook or a dashboard. 1-100 items.
		// Each `id` must be unique within the rule. Known types are validated
		// server-side against their `data` shape; unknown types are stored as given.
		artifacts?: matchN(1, [close({
			// Artifact payload as a JSON object string with at most 32 top-level keys. A
			// `runbook` carries `content` and a `dashboard` carries `dashboard_id`.
			// Semantically equal JSON produces no diff.
			data!: string

			// Artifact identifier, unique within the rule. 1-150 characters.
			id!: string

			// Artifact type, for example `runbook` or `dashboard`. 1-128 characters. Known
			// types are validated server-side against their expected `data` shape.
			type!: string
		}), [...close({
			// Artifact payload as a JSON object string with at most 32 top-level keys. A
			// `runbook` carries `content` and a `dashboard` carries `dashboard_id`.
			// Semantically equal JSON produces no diff.
			data!: string

			// Artifact identifier, unique within the rule. 1-150 characters.
			id!: string

			// Artifact type, for example `runbook` or `dashboard`. 1-128 characters. Known
			// types are validated server-side against their expected `data` shape.
			type!: string
		})]])

		// Timestamp of the rule's creation in ISO 8601 format.
		created_at?: string

		// Grouping configuration. When omitted, the rule is a single series: every row
		// the query returns belongs to the same alert group.
		grouping?: close({
			// Fields to group alerts by, for example `["host.name", "service.name"]`.
			// Should match the `BY` fields of the ES|QL query. Stored in the configured
			// order. 1-16 items of 1-256 characters.
			fields!: [...string]
		})

		// Whether the rule is enabled. Always sent, so a rule is created in or replaced
		// into the configured state in one request.
		enabled?: bool

		// Rule metadata.
		metadata!: close({
			// Human-readable description of the rule. 1-1024 characters.
			description?: string

			// Rule name. 1-256 characters.
			name!: string

			// Routing tags that link alerts from this rule to action policies: a policy
			// applies when its `matcher.tags` contains at least one of them. Only allowed
			// when `kind` is `alert`. 1-20 items of 1-128 characters.
			routing_tags?: [...string]

			// Tags for categorisation, for example `["production", "infra"]`. Stored in the
			// configured order. 1-20 items of 1-128 characters.
			tags?: [...string]
		})

		// Composite identifier of the rule in the form `<space_id>/<rule_id>`.
		id?: string

		// What the rule does when a group has no data. Required when `kind` is `alert`
		// and not allowed when `kind` is `signal`. Any strategy other than `ignore`
		// requires either `query.breach` or `no_data.query`, so a group with no data
		// can be told apart from one that stopped breaching.
		no_data?: close({
			// Optional ES|QL query that checks whether a group has data. When omitted,
			// `query.base` is used as the presence query, which then requires
			// `query.breach`. Not allowed when `strategy` is `ignore`. 1-10000 characters.
			query?: string

			// No-data strategy: `ignore` does not check for missing data, `keep_last` holds
			// the alert's current status, and `resolve` closes the alert the first time
			// the rule finds no data.
			strategy!: string
		})

		// Whether the rule creates alerts (`alert`) or only stores matching events
		// (`signal`). Immutable: changing it forces a new resource, so Terraform
		// destroys the rule and creates a new one.
		kind!: string

		// ES|QL query the rule evaluates.
		query!: close({
			// ES|QL query that specifies the data to evaluate. Must include a `FROM`
			// clause. Kibana applies the time filter from `schedule.lookback` using
			// `time_field`. 1-10000 characters.
			base!: string

			// Optional ES|QL clause appended to `query.base` that decides which rows
			// breach. When omitted, every row returned by `query.base` is a match, and a
			// `no_data` strategy other than `ignore` then requires `no_data.query`.
			breach?: close({
				// ES|QL clause appended to `query.base`, for example `WHERE avg_cpu > 0.85`.
				// Must not include a `FROM` clause. 1-10000 characters.
				segment!: string
			})
		})

		// Identifier of the rule within the space: 1-150 characters of letters, digits,
		// underscores, or hyphens. A UUID is generated when omitted. Changing it
		// forces a new resource. Re-using the id of a deleted rule is allowed but
		// discouraged: execution history, change history, and alerts recorded under it
		// are retained and attributed to the new rule. Ids appear in URLs and logs, so
		// keep them free of sensitive data.
		rule_id?: string

		// When an alert recovers. Required when `kind` is `alert` and not allowed when `kind` is `signal`.
		recovery?: close({
			// Independent ES|QL query, including its own `FROM` clause. Required when
			// `strategy` is `query` and not allowed otherwise. 1-10000 characters.
			query?: string

			// ES|QL clause appended to `query.base`, for example `WHERE avg_cpu < 0.60`.
			// Required when `strategy` is `condition` and not allowed otherwise. 1-10000
			// characters.
			segment?: string

			// Recovery strategy: `no_breach` recovers when the group no longer appears in
			// the breach results, `condition` when `query.base` plus `segment` returns the
			// group (requires `query.breach`), `query` when the separate `query` returns
			// the group, and `manual` never recovers automatically (the alert is closed by
			// a user action and `state_transition.recovering` has no effect).
			strategy!: string
		})

		// An identifier for the space. If space_id is not provided, the default space is used.
		space_id?: string

		// Execution schedule.
		schedule!: close({
			// Execution interval as an unsigned integer followed by `ms`, `s`, `m`, `h`,
			// `d`, or `w` (for example `5m`). At least `5s` and at most `365d`. The
			// deployment may enforce a higher minimum server-side.
			every!: string

			// Lookback window for the query in the same duration grammar (for example `5m`). At most `365d`.
			lookback?: string
		})

		// Document field Kibana uses with `schedule.lookback` to time-filter
		// `query.base`. Defaults to `@timestamp`. 1-256 characters.
		time_field?: string

		// How many consecutive matches, or how long a condition must hold, before an
		// alert becomes `active` or `inactive`. Only allowed when `kind` is `alert`.
		state_transition?: close({
			// How long an alert stays `pending` before it becomes `active`.
			pending?: close({
				// Consecutive matches the alert spends in `pending` before it becomes `active`
				// on the next one. `0` transitions on the first. 0-1000.
				count?: number

				// How `count` and `timeframe` combine when both are set: `and` requires both,
				// `or` requires either. Only allowed when both are set.
				operator?: string

				// Duration the condition must hold, for example `5m`, in the same duration
				// grammar as `schedule.every`. At most `365d`.
				timeframe?: string
			})

			// How long an alert stays `recovering` before it becomes `inactive`. Has no
			// effect when `recovery.strategy` is `manual`.
			recovering?: close({
				// Consecutive recoveries the alert spends in `recovering` before it becomes
				// `inactive` on the next one. `0` transitions on the first. 0-1000.
				count?: number

				// How `count` and `timeframe` combine when both are set: `and` requires both,
				// `or` requires either. Only allowed when both are set.
				operator?: string

				// Duration the condition must hold, for example `5m`, in the same duration
				// grammar as `schedule.every`. At most `365d`.
				timeframe?: string
			})
		})

		// Timestamp of the rule's last change in ISO 8601 format.
		updated_at?: string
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

		// Monotonically increasing configuration revision, incremented by the server on
		// every change and stamped on generated rule events as `rule.version`.
		version?: number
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
