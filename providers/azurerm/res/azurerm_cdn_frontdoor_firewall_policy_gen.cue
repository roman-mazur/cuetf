package res

import "list"

azurerm_cdn_frontdoor_firewall_policy: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_cdn_frontdoor_firewall_policy")
	close({
		custom_rule?:   matchN(1, [#custom_rule, list.MaxItems(100) & [...#custom_rule]])
		log_scrubbing?: matchN(1, [#log_scrubbing, list.MaxItems(1) & [...#log_scrubbing]])
		managed_rule?:  matchN(1, [#managed_rule, list.MaxItems(100) & [...#managed_rule]])
		timeouts?:      #timeouts

		// The Captcha cookie lifetime in minutes.
		captcha_cookie_expiration_in_minutes?: number

		// If a `custom_rule` block's action type is `block`, this is the response body.
		// The body must be specified in base64 encoding.
		custom_block_response_body?: string

		// If a `custom_rule` block's action type is `block`, this is the response status code.
		custom_block_response_status_code?: number

		// Whether the Front Door Firewall Policy is enabled.
		enabled?: bool

		// The Front Door Profiles frontend endpoints associated with this Front Door Firewall Policy.
		frontend_endpoint_ids?: [...string]
		id?:                    string

		// The JavaScript challenge cookie lifetime in minutes, after which the user will be revalidated.
		js_challenge_cookie_expiration_in_minutes?: number

		// The Front Door Firewall Policy mode.
		mode!: string

		// The name of the policy.
		name!: string

		// If action type is redirect, this field represents redirect URL for the client.
		redirect_url?: string

		// Whether policy managed rules should inspect the request body content.
		request_body_check_enabled?: bool

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The SKU's pricing tier for this Front Door Firewall Policy.
		sku_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#custom_rule: close({
		match_condition?: matchN(1, [
			_#defs."/$defs/custom_rule/$defs/match_condition",
			list.MaxItems(10) & [..._#defs."/$defs/custom_rule/$defs/match_condition"],
		])

		// The action to perform when the rule is matched.
		action!: string

		// Whether the rule is enabled.
		enabled?: bool

		// Gets name of the resource that is unique within a policy. This name can be
		// used to access the resource.
		name!: string

		// The priority of the rule. Rules with a lower value will be evaluated before
		// rules with a higher value.
		priority?: number

		// The rate limit duration in minutes.
		rate_limit_duration_in_minutes?: number

		// The rate limit threshold.
		rate_limit_threshold?: number

		// The type of rule.
		type!: string
	})

	#log_scrubbing: close({
		scrubbing_rule!: matchN(1, [
			_#defs."/$defs/log_scrubbing/$defs/scrubbing_rule",
			list.MaxItems(100) & list.MinItems(1) & [..._#defs."/$defs/log_scrubbing/$defs/scrubbing_rule"],
		])

		// Whether log scrubbing is enabled.
		enabled?: bool
	})

	#managed_rule: close({
		exclusion?: matchN(1, [
			_#defs."/$defs/managed_rule/$defs/exclusion",
			list.MaxItems(100) & [..._#defs."/$defs/managed_rule/$defs/exclusion"],
		])
		override?: matchN(1, [
			_#defs."/$defs/managed_rule/$defs/override",
			list.MaxItems(100) & [..._#defs."/$defs/managed_rule/$defs/override"],
		])

		// The action to perform for all default rule set rules when the managed rule is
		// matched or when the anomaly score is 5 or greater depending on which version
		// of the default rule set you are using.
		action!: string

		// The name of the managed rule to use with this resource.
		type!: string

		// The version of the managed rule to use with this resource. For
		// `Microsoft_DefaultRuleSet` the. For `BotProtection` the value must be
		// `preview-0.1` and for `Microsoft_BotManagerRuleSet` the.
		version!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/custom_rule/$defs/match_condition": close({
		// Up to `600` possible values to match. Limit is in total across all
		// `match_condition` blocks and `match_values` arguments.
		match_values!: [...string]

		// The request variable to compare with.
		match_variable!: string

		// Whether the result of the condition should be negated.
		negation_condition?: bool

		// Comparison type to use for matching with the variable value.
		operator!: string

		// Match against a specific key if the `match_variable` is `QueryString`,
		// `PostArgs`, `RequestHeader`, or `Cookies`.
		selector?: string

		// Up to `5` transforms to apply.
		transforms?: [...string]
	})

	_#defs: "/$defs/log_scrubbing/$defs/scrubbing_rule": close({
		// Whether this `scrubbing_rule` is enabled.
		enabled?: bool

		// The variable to be scrubbed from the logs.
		match_variable!: string

		// When the `match_variable` is a collection, operate on the `selector` to
		// specify which elements in the collection this `scrubbing_rule` applies to.
		operator?: string

		// When the `match_variable` is a collection, the `operator` is used to specify
		// which elements in the collection this `scrubbing_rule` applies to.
		selector?: string
	})

	_#defs: "/$defs/managed_rule/$defs/exclusion": close({
		// The variable type to be excluded.
		match_variable!: string

		// Comparison operator to apply to the selector when specifying which elements
		// in the collection this exclusion applies to.
		operator!: string

		// Selector for the value in the `match_variable` attribute this exclusion applies to.
		selector!: string
	})

	_#defs: "/$defs/managed_rule/$defs/override": close({
		exclusion?: matchN(1, [
			_#defs."/$defs/managed_rule/$defs/override/$defs/exclusion",
			list.MaxItems(100) & [..._#defs."/$defs/managed_rule/$defs/override/$defs/exclusion"],
		])
		rule?: matchN(1, [
			_#defs."/$defs/managed_rule/$defs/override/$defs/rule",
			list.MaxItems(1000) & [..._#defs."/$defs/managed_rule/$defs/override/$defs/rule"],
		])

		// The managed rule group to override.
		rule_group_name!: string
	})

	_#defs: "/$defs/managed_rule/$defs/override/$defs/exclusion": close({
		// The variable type to be excluded.
		match_variable!: string

		// Comparison operator to apply to the selector when specifying which elements
		// in the collection this exclusion applies to.
		operator!: string

		// Selector for the value in the `match_variable` attribute this exclusion applies to.
		selector!: string
	})

	_#defs: "/$defs/managed_rule/$defs/override/$defs/rule": close({
		exclusion?: matchN(1, [
			_#defs."/$defs/managed_rule/$defs/override/$defs/rule/$defs/exclusion",
			list.MaxItems(100) & [..._#defs."/$defs/managed_rule/$defs/override/$defs/rule/$defs/exclusion"],
		])

		// The action to be applied when the managed rule matches or when the anomaly score is 5 or greater.
		action!: string

		// Whether the managed rule override is enabled.
		enabled?: bool

		// Identifier for the managed rule.
		rule_id!: string
	})

	_#defs: "/$defs/managed_rule/$defs/override/$defs/rule/$defs/exclusion": close({
		// The variable type to be excluded.
		match_variable!: string

		// Comparison operator to apply to the selector when specifying which elements
		// in the collection this exclusion applies to.
		operator!: string

		// Selector for the value in the `match_variable` attribute this exclusion applies to.
		selector!: string
	})
}
