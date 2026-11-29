package res

azurerm_advisor_suppression: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_advisor_suppression")
	close({
		timeouts?: #timeouts
		id?:       string

		// The Name which should be used for this Advisor suppression.
		name!: string

		// The ID of the Advisor recommendation to suppress.
		recommendation_id!: string

		// The ID of the Resource to suppress the Advisor recommendation for.
		resource_id!: string

		// The GUID of the suppression.
		suppression_id?: string

		// An optional time to live value. If omitted, the suppression will not expire.
		ttl?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
