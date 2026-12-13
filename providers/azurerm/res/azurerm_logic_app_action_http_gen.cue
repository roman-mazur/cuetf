package res

azurerm_logic_app_action_http: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_logic_app_action_http")
	close({
		run_after?: matchN(1, [#run_after, [...#run_after]])
		timeouts?:  #timeouts

		// The HTTP Body that should be sent to the `uri` when this HTTP Action is triggered.
		body?: string

		// A Map of Key-Value Pairs that should be sent to the `uri` when this HTTP Action is triggered.
		headers?: [string]: string
		id?: string

		// The ID of the Logic App Workflow.
		logic_app_id!: string

		// The HTTP Method which should be used for this HTTP Action.
		method!: string

		// The name of the HTTP Action to be created within the Logic App Workflow.
		name!: string

		// A Map of Key-Value Pairs that should be sent to the `uri` when this HTTP Action is triggered.
		queries?: [string]: string

		// The URI which will be called when this HTTP Action is triggered.
		uri!: string
	})

	#run_after: close({
		// The name of the precedent HTTP Action.
		action_name!: string

		// The expected result of the precedent HTTP Action, only after which the
		// current HTTP Action will be triggered.
		action_result!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
