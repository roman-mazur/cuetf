package data

azurerm_advisor_recommendations: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_advisor_recommendations")
	close({
		timeouts?: #timeouts

		// A list of categories in which the Advisor Recommendations will be listed.
		filter_by_category?: [...string]

		// A list of recommendation types about which the Advisor Recommendations will be listed.
		filter_by_recommendation_type_guids?: [...string]

		// A set of Resource Groups about which the Advisor Recommendations will be listed.
		filter_by_resource_groups?: [...string]

		// A list of resource about which the Advisor Recommendations will be listed.
		filter_by_resource_ids?: [...string]
		id?:                     string
		recommendations?: [...close({
			category?:               string
			description?:            string
			id?:                     string
			impact?:                 string
			recommendation_name?:    string
			recommendation_type_id?: string
			resource_name?:          string
			resource_type?:          string
			suppression_names?:      [...string]
			updated_time?:           string
		})]
	})

	#timeouts: close({read?: string})
}
