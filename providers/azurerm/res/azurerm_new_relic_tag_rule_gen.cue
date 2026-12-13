package res

azurerm_new_relic_tag_rule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_new_relic_tag_rule")
	close({
		log_tag_filter?:    matchN(1, [#log_tag_filter, [...#log_tag_filter]])
		metric_tag_filter?: matchN(1, [#metric_tag_filter, [...#metric_tag_filter]])
		timeouts?:          #timeouts

		// Whether activity logs from Azure resources should be sent for the Monitor resource.
		activity_log_enabled?: bool

		// Whether Azure Active Directory logs should be sent for the Monitor resource.
		azure_active_directory_log_enabled?: bool
		id?:                                 string

		// Whether metrics should be sent for the Monitor resource.
		metric_enabled?: bool

		// The ID of the New Relic Monitor this Tag Rule should be created within.
		monitor_id!: string

		// Whether subscription logs should be sent for the Monitor resource.
		subscription_log_enabled?: bool
	})

	#log_tag_filter: close({
		// Valid actions for a filtering tag. Exclusion takes priority over inclusion.
		action!: string

		// The name (also known as the key) of the tag.
		name!: string

		// The value of the tag.
		value!: string
	})

	#metric_tag_filter: close({
		// Valid actions for a filtering tag. Exclusion takes priority over inclusion.
		action!: string

		// The name (also known as the key) of the tag.
		name!: string

		// The value of the tag.
		value!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
