package res

import "list"

azurerm_cognitive_account_rai_policy: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_cognitive_account_rai_policy")
	close({
		content_filter!: matchN(1, [#content_filter, list.MinItems(1) & [...#content_filter]])
		timeouts?:       #timeouts

		// The name of the base policy to use for this RAI Policy.
		base_policy_name!: string

		// The ID of the Cognitive Service Account to which this RAI Policy should be associated.
		cognitive_account_id!: string
		id?:                   string

		// The mode of the RAI Policy.
		mode?: string

		// The name of the Cognitive Service Account RAI Policy.
		name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#content_filter: close({
		// Whether the filter should block content.
		block_enabled!: bool

		// Whether the filter is enabled.
		filter_enabled!: bool

		// The name of the content filter.
		name!: string

		// The severity threshold for the filter.
		severity_threshold?: string

		// Content source to apply the content filter.
		source!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
