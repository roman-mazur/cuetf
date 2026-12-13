package res

import "list"

azurerm_web_application_firewall_policy: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_web_application_firewall_policy")
	close({
		custom_rules?:    matchN(1, [#custom_rules, [...#custom_rules]])
		managed_rules!:   matchN(1, [#managed_rules, list.MaxItems(1) & list.MinItems(1) & [...#managed_rules]])
		policy_settings?: matchN(1, [#policy_settings, list.MaxItems(1) & [...#policy_settings]])
		timeouts?:        #timeouts

		// A list of HTTP Listener IDs from an `azurerm_application_gateway`.
		http_listener_ids?: [...string]
		id?:                string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the policy.
		name!: string

		// A list of URL Path Map Path Rule IDs from an `azurerm_application_gateway`.
		path_based_rule_ids?: [...string]

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
		resource_group_name!: string
	})

	#custom_rules: close({
		match_conditions!: matchN(1, [
			_#defs."/$defs/custom_rules/$defs/match_conditions",
			list.MinItems(1) & [..._#defs."/$defs/custom_rules/$defs/match_conditions"],
		])

		// Type of action.
		action!: string

		// Describes if the policy is in enabled state or disabled state.
		enabled?: bool

		// What grouping the rate limit will count requests by.
		group_rate_limit_by?: string

		// The name of the resource that is unique within a policy. This name can be
		// used to access the resource.
		name?: string

		// Describes priority of the rule. Rules with a lower value will be evaluated
		// before rules with a higher value.
		priority!: number

		// The duration at which the rate limit policy will be applied.
		rate_limit_duration?: string

		// The threshold value for the rate limit policy.
		rate_limit_threshold?: number

		// Describes the type of rule.
		rule_type!: string
	})

	#managed_rules: close({
		exception?: matchN(1, [
			_#defs."/$defs/managed_rules/$defs/exception",
			list.MaxItems(60) & [..._#defs."/$defs/managed_rules/$defs/exception"],
		])
		exclusion?: matchN(1, [
			_#defs."/$defs/managed_rules/$defs/exclusion",
			[..._#defs."/$defs/managed_rules/$defs/exclusion"],
		])
		managed_rule_set!: matchN(1, [
			_#defs."/$defs/managed_rules/$defs/managed_rule_set",
			list.MinItems(1) & [..._#defs."/$defs/managed_rules/$defs/managed_rule_set"],
		])
	})

	#policy_settings: close({
		log_scrubbing?: matchN(1, [
			_#defs."/$defs/policy_settings/$defs/log_scrubbing",
			list.MaxItems(1) & [..._#defs."/$defs/policy_settings/$defs/log_scrubbing"],
		])

		// Describes if the policy is in enabled state or disabled state.
		enabled?: bool

		// Whether the firewall should block a request with upload size greater than
		// `file_upload_limit_in_mb`.
		file_upload_enforcement?: bool

		// The File Upload Limit in MB.
		file_upload_limit_in_mb?: number

		// The JavaScript challenge cookie validity lifetime in minutes. The user is
		// challenged after the lifetime expires.
		js_challenge_cookie_expiration_in_minutes?: number

		// The Maximum Request Body Size in KB.
		max_request_body_size_in_kb?: number

		// Describes if it is in detection mode or prevention mode at the policy level.
		mode?: string

		// Whether Request Body Inspection is enabled.
		request_body_check?: bool

		// Whether the firewall should block a request with body size greater than
		// `max_request_body_size_in_kb`.
		request_body_enforcement?: bool

		// The maximum request body inspection limit in KB for the Web Application Firewall.
		request_body_inspect_limit_in_kb?: number
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/custom_rules/$defs/match_conditions": close({
		match_variables!: matchN(1, [
			_#defs."/$defs/custom_rules/$defs/match_conditions/$defs/match_variables",
			list.MinItems(1) & [..._#defs."/$defs/custom_rules/$defs/match_conditions/$defs/match_variables"],
		])

		// A list of match values. This is **Required** when the `operator` is not `Any`.
		match_values?: [...string]

		// Describes if this is negate condition.
		negation_condition?: bool

		// Describes operator to be matched.
		operator!: string

		// A list of transformations to do before the match is attempted.
		transforms?: [...string]
	})

	_#defs: "/$defs/custom_rules/$defs/match_conditions/$defs/match_variables": close({
		// Describes field of the matchVariable collection.
		selector?: string

		// The name of the Match Variable.
		variable_name!: string
	})

	_#defs: "/$defs/managed_rules/$defs/exception": close({
		exception_rule_set!: matchN(1, [
			_#defs."/$defs/managed_rules/$defs/exception/$defs/exception_rule_set",
			list.MinItems(1) & [..._#defs."/$defs/managed_rules/$defs/exception/$defs/exception_rule_set"],
		])

		// The request attribute to match.
		match_variable!: string

		// The request header selector to match.
		selector?: string

		// The operator used to match `selector`.
		selector_match_operator?: string

		// The operator used to match `values`.
		value_match_operator!: string

		// A non-empty list of values to match.
		values!: [...string]
	})

	_#defs: "/$defs/managed_rules/$defs/exception/$defs/exception_rule_set": close({
		rule_group?: matchN(1, [
			_#defs."/$defs/managed_rules/$defs/exception/$defs/exception_rule_set/$defs/rule_group",
			[..._#defs."/$defs/managed_rules/$defs/exception/$defs/exception_rule_set/$defs/rule_group"],
		])

		// The rule set type.
		type!: string

		// The rule set version.
		version!: string
	})

	_#defs: "/$defs/managed_rules/$defs/exception/$defs/exception_rule_set/$defs/rule_group": close({
		rule_group_name!: string
		rules?:           [...string]
	})

	_#defs: "/$defs/managed_rules/$defs/exclusion": close({
		excluded_rule_set?: matchN(1, [
			_#defs."/$defs/managed_rules/$defs/exclusion/$defs/excluded_rule_set",
			list.MaxItems(1) & [..._#defs."/$defs/managed_rules/$defs/exclusion/$defs/excluded_rule_set"],
		])

		// The name of the Match Variable.
		match_variable!: string

		// Describes field of the matchVariable collection.
		selector!: string

		// Describes operator to be matched.
		selector_match_operator!: string
	})

	_#defs: "/$defs/managed_rules/$defs/exclusion/$defs/excluded_rule_set": close({
		rule_group?: matchN(1, [
			_#defs."/$defs/managed_rules/$defs/exclusion/$defs/excluded_rule_set/$defs/rule_group",
			[..._#defs."/$defs/managed_rules/$defs/exclusion/$defs/excluded_rule_set/$defs/rule_group"],
		])

		// The rule set type.
		type?: string

		// The rule set version.
		version?: string
	})

	_#defs: "/$defs/managed_rules/$defs/exclusion/$defs/excluded_rule_set/$defs/rule_group": close({
		excluded_rules?:  [...string]
		rule_group_name!: string
	})

	_#defs: "/$defs/managed_rules/$defs/managed_rule_set": close({
		rule_group_override?: matchN(1, [
			_#defs."/$defs/managed_rules/$defs/managed_rule_set/$defs/rule_group_override",
			[..._#defs."/$defs/managed_rules/$defs/managed_rule_set/$defs/rule_group_override"],
		])

		// The rule set type.
		type?: string

		// The rule set version.
		version!: string
	})

	_#defs: "/$defs/managed_rules/$defs/managed_rule_set/$defs/rule_group_override": close({
		rule?: matchN(1, [
			_#defs."/$defs/managed_rules/$defs/managed_rule_set/$defs/rule_group_override/$defs/rule",
			[..._#defs."/$defs/managed_rules/$defs/managed_rule_set/$defs/rule_group_override/$defs/rule"],
		])

		// The name of the Rule Group.
		rule_group_name!: string
	})

	_#defs: "/$defs/managed_rules/$defs/managed_rule_set/$defs/rule_group_override/$defs/rule": close({
		// Describes the override action to be applied when rule matches. `JSChallenge`
		// is only valid for rulesets of type `Microsoft_BotManagerRuleSet`.
		action?: string

		// Describes if the managed rule is in enabled state or disabled state.
		enabled?: bool

		// Identifier for the managed rule.
		id!: string
	})

	_#defs: "/$defs/policy_settings/$defs/log_scrubbing": close({
		rule?: matchN(1, [
			_#defs."/$defs/policy_settings/$defs/log_scrubbing/$defs/rule",
			[..._#defs."/$defs/policy_settings/$defs/log_scrubbing/$defs/rule"],
		])

		// Whether the log scrubbing is enabled or disabled.
		enabled?: bool
	})

	_#defs: "/$defs/policy_settings/$defs/log_scrubbing/$defs/rule": close({
		// Describes if the managed rule is in enabled state or disabled state.
		enabled?:        bool
		match_variable!: string

		// When matchVariable is a collection, operator used to specify which elements
		// in the collection this rule applies to.
		selector?:                string
		selector_match_operator?: string
	})
}
