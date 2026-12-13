package res

azurerm_sentinel_watchlist_item: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_sentinel_watchlist_item")
	close({
		timeouts?: #timeouts
		id?:       string

		// The name in UUID format which should be used for this Sentinel Watchlist Item.
		name?: string

		// The key-value pairs of the Sentinel Watchlist Item.
		properties!: [string]: string

		// The ID of the Sentinel Watchlist that this Item resides in.
		watchlist_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
