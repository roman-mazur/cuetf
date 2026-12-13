package res

azurerm_logic_app_trigger_http_request: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_logic_app_trigger_http_request")
	close({
		timeouts?: #timeouts

		// The URL of the Trigger within the Logic App Workflow. For use with certain
		// resources like
		// [monitor_action_group](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/monitor_action_group)
		// and
		// [security_center_automation](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/security_center_automation).
		callback_url?: string
		id?:           string

		// The ID of the Logic App Workflow.
		logic_app_id!: string

		// The HTTP Method which the request will be using.
		method?: string

		// The name of the HTTP Request Trigger to be created within the Logic App Workflow.
		name!: string

		// The Relative Path used for this Request.
		relative_path?: string

		// A JSON Blob defining the Schema of the incoming request. This needs to be valid JSON.
		schema!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
