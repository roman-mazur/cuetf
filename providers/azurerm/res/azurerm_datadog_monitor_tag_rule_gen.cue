package res

azurerm_datadog_monitor_tag_rule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_datadog_monitor_tag_rule")
	close({
		log?:      matchN(1, [#log, [...#log]])
		metric?:   matchN(1, [#metric, [...#metric]])
		timeouts?: #timeouts

		// The Datadog Monitor ID which should be used for this Datadog Monitor Tag Rule.
		datadog_monitor_id!: string
		id?:                 string

		// The name of the Tag Rules configuration.
		name?: string
	})

	#log: close({
		filter?: matchN(1, [_#defs."/$defs/log/$defs/filter", [..._#defs."/$defs/log/$defs/filter"]])

		// Whether AAD logs should be sent for the Monitor resource.
		aad_log_enabled?: bool

		// Whether Azure resource logs should be sent for the Monitor resource.
		resource_log_enabled?: bool

		// Whether Azure subscription logs should be sent for the Monitor resource.
		subscription_log_enabled?: bool
	})

	#metric: close(
		{filter?: matchN(1, [_#defs."/$defs/metric/$defs/filter", [..._#defs."/$defs/metric/$defs/filter"]])},
	)

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/log/$defs/filter": close({
		action!: string

		// Name of the Tag.
		name!: string

		// Value of the Tag.
		value!: string
	})

	_#defs: "/$defs/metric/$defs/filter": close({
		action!: string

		// Name of the Tag.
		name!: string

		// Value of the Tag.
		value!: string
	})
}
