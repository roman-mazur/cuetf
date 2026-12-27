package res

elasticstack_kibana_alerting_rule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/elasticstack_kibana_alerting_rule")
	close({
		actions?:           matchN(1, [#actions, [...#actions]])
		kibana_connection?: matchN(1, [#kibana_connection, [...#kibana_connection]])

		// A number that indicates how many consecutive runs need to meet the rule
		// conditions for an alert to occur.
		alert_delay?: number

		// Linked assets for the alerting rule: an investigation guide and/or references
		// to related dashboards, so that runbooks and context are co-located with the
		// alert configuration as code. At least one of `investigation_guide` or
		// `dashboards` must be set. Requires Elastic Stack 9.1 or higher to write; on
		// stacks older than 9.5.0 the Kibana GET API does not return artifacts
		// (elastic/kibana#247279), so `terraform import` will not populate this
		// attribute and external changes to artifacts made outside Terraform will not
		// be detected by refresh. Omitting this attribute does not clear artifacts
		// already stored on the rule in Kibana.
		artifacts?: close({
			// A list of Kibana dashboards linked to the rule, each referenced by its
			// saved-object `id`. Links related dashboards alongside the alert
			// configuration as code. Requires Elastic Stack 9.1 or higher to write; the
			// linked ids round-trip from the API and `terraform import` populates them
			// only on 9.5.0+ (elastic/kibana#247279). Order is significant (this is an
			// ordered list).
			dashboards?: matchN(1, [close({
				// The Kibana dashboard saved-object id.
				id!: string
			}), [...close({
				// The Kibana dashboard saved-object id.
				id!: string
			})]])

			// An investigation guide attached to the rule. Provide the guide either inline
			// via `content`, or from a local file via `content_path` (in which case the
			// provider tracks a SHA-256 `checksum` of the file to detect external
			// changes). Exactly one of `content` or `content_path` must be set. Requires
			// Elastic Stack 9.1 or higher to write; inline-`content` round-trips from the
			// API and `terraform import` require 9.5.0+ (elastic/kibana#247279).
			investigation_guide?: close({
				// SHA-256 checksum of the file at `content_path`, used to detect drift.
				// Computed; not user-settable.
				checksum?: string

				// Inline investigation guide content (Markdown). Mutually exclusive with `content_path`.
				content?: string

				// Path to a local file whose contents are used as the investigation guide. The
				// provider computes a SHA-256 `checksum` of the file at plan time to detect
				// external changes. Mutually exclusive with `content`.
				content_path?: string
			})
		})

		// The name of the application or feature that owns the rule.
		consumer!: string

		// Rule-level [flapping
		// detection](https://www.elastic.co/guide/en/kibana/master/alerting-settings.html)
		// (Kibana **8.16** or higher). When this object is set in configuration,
		// `look_back_window` and `status_change_threshold` are required. The optional
		// `enabled` attribute is supported only from **Elastic Stack 9.3** onward;
		// configuring it against an older stack returns an error. When `flapping` is
		// omitted from configuration on update, Terraform retains the previous value,
		// so existing server-side flapping settings are not cleared by that omission.
		flapping?: close({
			// Whether the rule may enter the flapping state. When unset, the Kibana default
			// applies. Supported only from Elastic Stack 9.3 onward.
			enabled?: bool

			// Minimum number of rule runs in which the status change threshold must be met.
			look_back_window?: number

			// Minimum number of times an alert must switch between active and recovered
			// within the look-back window.
			status_change_threshold?: number
		})

		// Indicates if you want to run the rule on an interval basis.
		enabled?: bool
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

		// Generated ID for the alerting rule.
		id?: string

		// The check interval, which specifies how frequently the rule conditions are
		// checked. The interval must be specified in seconds, minutes, hours or days.
		interval!: string

		// The name of the rule. While this name does not have to be unique, a
		// distinctive name can help you identify a rule.
		name!: string

		// Required until v8.6.0. Deprecated in v8.13.0. Use the `notify_when` property
		// in the action `frequency` object instead. Defines how often alerts generate
		// actions. Valid values include: `onActionGroupChange`: Actions run when the
		// alert status changes; `onActiveAlert`: Actions run when the alert becomes
		// active and at each check interval while the rule conditions are met;
		// `onThrottleInterval`: Actions run when the alert becomes active and at the
		// interval specified in the throttle property while the rule conditions are
		// met. NOTE: This is a rule level property; if you update the rule in Kibana,
		// it is automatically changed to use action-specific `notify_when` values.
		notify_when?: string

		// The rule parameters, which differ for each rule type.
		params!: string

		// The identifier for the rule. Until Kibana version 8.17.0 this should be a
		// UUID v1 or v4, for later versions any format can be used. If it is omitted,
		// an ID is randomly generated.
		rule_id?: string

		// The ID of the rule type that you want to call when the rule is scheduled to
		// run. For more information about the valid values, list the rule types using
		// [Get rule types
		// API](https://www.elastic.co/guide/en/kibana/master/list-rule-types-api.html)
		// or refer to the [Rule types
		// documentation](https://www.elastic.co/guide/en/kibana/master/rule-types.html).
		rule_type_id!: string

		// ID of the scheduled task that will execute the alert.
		scheduled_task_id?: string

		// An identifier for the space. If space_id is not provided, the default space is used.
		space_id?: string

		// A list of tag names that are applied to the rule.
		tags?: [...string]

		// Deprecated in 8.13.0. Defines how often an alert generates repeated actions.
		// This custom action interval must be specified in seconds, minutes, hours, or
		// days. For example, 10m or 1h. This property is applicable only if
		// `notify_when` is `onThrottleInterval`. NOTE: This is a rule level property;
		// if you update the rule in Kibana, it is automatically changed to use
		// action-specific `throttle` values.
		//
		// Kibana cannot clear this deprecated rule-level value via the update API: once
		// set, omitting or sending `null` in a subsequent PUT is preserved
		// server-side. The provider therefore marks `throttle` as Computed with
		// `UseStateForUnknown` so removing it from configuration does not surface a
		// provider inconsistency error; the value persists in state until the rule is
		// recreated. If you switch the rule to use per-action `frequency` instead, the
		// provider plans `throttle` as unknown (via the shared `StringSetUnknownIf`
		// plan modifier) so the stale value is not sent alongside per-action
		// frequency; state will then reflect whatever Kibana returns. To fully drop a
		// rule-level `throttle`, recreate the resource (for example with `terraform
		// taint`).
		throttle?: string
	})

	#actions: close({
		alerts_filter?: _#defs."/$defs/actions/$defs/alerts_filter"
		frequency?:     _#defs."/$defs/actions/$defs/frequency"

		// The group name, which affects when the action runs (for example, when the
		// threshold is met or when the alert is recovered). Each rule type has a list
		// of valid action group names.
		group?: string

		// The identifier for the connector saved object.
		id!: string

		// The parameters for the action, which are sent to the connector.
		params!: string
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

	_#defs: "/$defs/actions/$defs/alerts_filter": close({
		timeframe?: _#defs."/$defs/actions/$defs/alerts_filter/$defs/timeframe"

		// Defines a query filter that determines whether the action runs. Written in
		// Kibana Query Language (KQL).
		kql?: string
	})

	_#defs: "/$defs/actions/$defs/alerts_filter/$defs/timeframe": close({
		// Defines the days of the week that the action can run, represented as an array
		// of numbers. For example, 1 represents Monday. An empty array is equivalent
		// to specifying all the days of the week.
		days?: [...number]

		// Defines the range of time in a day that the action can run. The end of the
		// time frame in 24-hour notation (hh:mm).
		hours_end?: string

		// Defines the range of time in a day that the action can run. The start of the
		// time frame in 24-hour notation (hh:mm).
		hours_start?: string

		// The ISO time zone for the hours values. Values such as UTC and UTC+1 also
		// work but lack built-in daylight savings time support and are not
		// recommended.
		timezone?: string
	})

	_#defs: "/$defs/actions/$defs/frequency": close({
		// Defines how often alerts generate actions. Valid values include:
		// `onActionGroupChange`: Actions run when the alert status changes;
		// `onActiveAlert`: Actions run when the alert becomes active and at each check
		// interval while the rule conditions are met; `onThrottleInterval`: Actions
		// run when the alert becomes active and at the interval specified in the
		// throttle property while the rule conditions are met.
		notify_when?: string

		// Indicates whether the action is a summary.
		summary?: bool

		// Defines how often an alert generates repeated actions. This custom action
		// interval must be specified in seconds, minutes, hours, or days. For example,
		// 10m or 1h. This property is applicable only if `notify_when` is
		// `onThrottleInterval`.
		throttle?: string
	})
}
