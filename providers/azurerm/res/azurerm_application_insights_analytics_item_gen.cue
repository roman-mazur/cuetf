package res

azurerm_application_insights_analytics_item: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_application_insights_analytics_item")
	close({
		timeouts?: #timeouts

		// The ID of the Application Insights component on which the Analytics Item exists.
		application_insights_id!: string

		// The content for the Analytics Item, for example the query text if `type` is `query`.
		content!: string

		// The alias to use for the function.
		function_alias?: string
		id?:             string

		// The name of the Application Insights Analytics Item.
		name!: string

		// The scope for the Analytics Item.
		scope!: string

		// A string containing the time the Analytics Item was created.
		time_created?: string

		// A string containing the time the Analytics Item was last modified.
		time_modified?: string

		// The type of Analytics Item to create.
		type!: string

		// A string indicating the version of the query format.
		version?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
