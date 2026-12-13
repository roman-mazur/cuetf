package res

azurerm_sentinel_watchlist: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_sentinel_watchlist")
	close({
		timeouts?:         #timeouts
		default_duration?: string

		// The description of this Sentinel Watchlist.
		description?: string

		// The display name of this Sentinel Watchlist.
		display_name!: string

		// The key used to optimize query performance when using Watchlist for joins with other data.
		item_search_key!: string
		id?:              string

		// A list of labels related to this Sentinel Watchlist.
		labels?: [...string]

		// The ID of the Log Analytics Workspace where this Sentinel Watchlist resides in.
		log_analytics_workspace_id!: string

		// The name which should be used for this Sentinel Watchlist.
		name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
