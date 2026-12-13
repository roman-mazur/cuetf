package res

azurerm_logic_app_action_custom: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_logic_app_action_custom")
	close({
		timeouts?: #timeouts

		// The JSON Blob defining the Body of this Custom Action.
		body!: string
		id?:   string

		// The ID of the Logic App Workflow.
		logic_app_id!: string

		// The name of the HTTP Action to be created within the Logic App Workflow.
		name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
