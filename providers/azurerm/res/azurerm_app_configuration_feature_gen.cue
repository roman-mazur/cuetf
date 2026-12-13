package res

azurerm_app_configuration_feature: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_app_configuration_feature")
	close({
		custom_filter?:     matchN(1, [#custom_filter, [...#custom_filter]])
		targeting_filter?:  matchN(1, [#targeting_filter, [...#targeting_filter]])
		timeouts?:          #timeouts
		timewindow_filter?: matchN(1, [#timewindow_filter, [...#timewindow_filter]])

		// The ID of the App Configuration.
		configuration_store_id!: string

		// The description of the App Configuration Feature.
		description?: string

		// The status of the App Configuration Feature.
		enabled?: bool
		etag?:    string

		// The key of the App Configuration Feature. The value for `name` will be used
		// if this is unspecified.
		key?: string
		id?:  string

		// The label of the App Configuration Feature.
		label?: string

		// Whether this App Configuration Feature should be Locked to prevent changes.
		locked?: bool

		// The name of the App Configuration Feature.
		name!: string

		// A number representing the value of the percentage required to enable this feature.
		percentage_filter_value?: number

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#custom_filter: close({
		// The name of the custom filter.
		name!: string
		parameters?: [string]: string
	})

	#targeting_filter: close({
		groups?: matchN(1, [
			_#defs."/$defs/targeting_filter/$defs/groups",
			[..._#defs."/$defs/targeting_filter/$defs/groups"],
		])

		// A number representing the percentage of the entire user base.
		default_rollout_percentage!: number

		// A list of users to target for this feature.
		users?: [...string]
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	#timewindow_filter: close({
		// The latest timestamp the feature is enabled. The timestamp must be in RFC3339 format.
		end?: string

		// The earliest timestamp the feature is enabled. The timestamp must be in RFC3339 format.
		start?: string
	})

	_#defs: "/$defs/targeting_filter/$defs/groups": close({
		// The name of the group.
		name!: string

		// Rollout percentage of the group.
		rollout_percentage!: number
	})
}
