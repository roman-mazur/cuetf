package res

import "list"

azurerm_frontdoor_firewall_policy: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_frontdoor_firewall_policy")
	close({
		custom_rule?:  matchN(1, [#custom_rule, list.MaxItems(100) & [...#custom_rule]])
		managed_rule?: matchN(1, [#managed_rule, list.MaxItems(100) & [...#managed_rule]])
		timeouts?:     #timeouts

		// If a `custom_rule` block's action type is `block`, this is the response body.
		// The body must be specified in base64 encoding.
		custom_block_response_body?: string

		// If a `custom_rule` block's action type is `block`, this is the response status code.
		custom_block_response_status_code?: number

		// Whether the policy is enabled.
		enabled?: bool

		// The Frontend Endpoints associated with this Front Door Web Application Firewall Policy.
		frontend_endpoint_ids?: [...string]
		id?:                    string

		// The Azure Region in which the resource exists.
		location?: string

		// The Firewall Policy mode.
		mode?: string

		// The name of the policy.
		name!: string

		// If action type is redirect, this field represents redirect URL for the client.
		redirect_url?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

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

		// The name of the resource that is unique within a policy. This name can be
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

	#managed_rule: close({
		exclusion?: matchN(1, [
			_#defs."/$defs/managed_rule/$defs/exclusion",
			list.MaxItems(100) & [..._#defs."/$defs/managed_rule/$defs/exclusion"],
		])
		override?: matchN(1, [
			_#defs."/$defs/managed_rule/$defs/override",
			list.MaxItems(100) & [..._#defs."/$defs/managed_rule/$defs/override"],
		])

		// The name of the managed rule to use with this resource.
		type!: string

		// The version on the managed rule to use with this resource.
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
		// `PostArgs`, `RequestHeader` or `Cookies`.
		selector?: string

		// Up to `5` transforms to apply.
		transforms?: [...string]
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

		// The action to be applied when the rule matches.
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
