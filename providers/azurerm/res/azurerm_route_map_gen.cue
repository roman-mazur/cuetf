package res

azurerm_route_map: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_route_map")
	close({
		rule?:     matchN(1, [#rule, [...#rule]])
		timeouts?: #timeouts
		id?:       string

		// The name which should be used for this Route Map.
		name!: string

		// The resource ID of the Virtual Hub.
		virtual_hub_id!: string
	})

	#rule: close({
		action?: matchN(1, [_#defs."/$defs/rule/$defs/action", [..._#defs."/$defs/rule/$defs/action"]])
		match_criterion?: matchN(1, [
			_#defs."/$defs/rule/$defs/match_criterion",
			[..._#defs."/$defs/rule/$defs/match_criterion"],
		])

		// The unique name for the rule.
		name!: string

		// The next step after the rule is evaluated.
		next_step_if_matched?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/rule/$defs/action": close({
		parameter?: matchN(1, [
			_#defs."/$defs/rule/$defs/action/$defs/parameter",
			[..._#defs."/$defs/rule/$defs/action/$defs/parameter"],
		])

		// The type of the action to be taken.
		type!: string
	})

	_#defs: "/$defs/rule/$defs/action/$defs/parameter": close({
		// A list of AS paths.
		as_path?: [...string]

		// A list of BGP communities.
		community?: [...string]

		// A list of route prefixes.
		route_prefix?: [...string]
	})

	_#defs: "/$defs/rule/$defs/match_criterion": close({
		// A list of AS paths which this criterion matches.
		as_path?: [...string]

		// A list of BGP communities which this criterion matches.
		community?: [...string]

		// The match condition to apply the rule of the Route Map.
		match_condition!: string

		// A list of route prefixes which this criterion matches.
		route_prefix?: [...string]
	})
}
