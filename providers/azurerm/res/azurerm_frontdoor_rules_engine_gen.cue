package res

import "list"

azurerm_frontdoor_rules_engine: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_frontdoor_rules_engine")
	close({
		rule?:     matchN(1, [#rule, list.MaxItems(100) & [...#rule]])
		timeouts?: #timeouts

		// Whether this Rules engine configuration is enabled.
		enabled?: bool

		// The name of the Front Door instance.
		frontdoor_name!: string
		id?:             string

		// The Azure Region in which the resource exists.
		location?: string

		// The name of the Rules engine configuration.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string
	})

	#rule: close({
		action?: matchN(1, [
			_#defs."/$defs/rule/$defs/action",
			list.MaxItems(1) & [..._#defs."/$defs/rule/$defs/action"],
		])
		match_condition?: matchN(1, [
			_#defs."/$defs/rule/$defs/match_condition",
			list.MaxItems(100) & [..._#defs."/$defs/rule/$defs/match_condition"],
		])

		// The name of the rule.
		name!: string

		// Priority of the rule, must be unique per rules engine definition.
		priority!: number
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/rule/$defs/action": close({
		request_header?: matchN(1, [
			_#defs."/$defs/rule/$defs/action/$defs/request_header",
			list.MaxItems(100) & [..._#defs."/$defs/rule/$defs/action/$defs/request_header"],
		])
		response_header?: matchN(1, [
			_#defs."/$defs/rule/$defs/action/$defs/response_header",
			list.MaxItems(100) & [..._#defs."/$defs/rule/$defs/action/$defs/response_header"],
		])
	})

	_#defs: "/$defs/rule/$defs/action/$defs/request_header": close({
		// The action to take on the header.
		header_action_type?: string

		// The header name.
		header_name?: string

		// The header value.
		value?: string
	})

	_#defs: "/$defs/rule/$defs/action/$defs/response_header": close({
		// The action to take on the header.
		header_action_type?: string

		// The header name.
		header_name?: string

		// The header value.
		value?: string
	})

	_#defs: "/$defs/rule/$defs/match_condition": close({
		// Whether to negate the condition.
		negate_condition?: bool

		// The condition operator.
		operator!: string

		// Match against a specific key when `variable` is set to `PostArgs` or
		// `RequestHeader`. It cannot be used with `QueryString` and `RequestMethod`.
		selector?: string

		// The condition transform.
		transform?: [...string]

		// A list of values.
		value?: [...string]

		// The condition variable.
		variable?: string
	})
}
