package data

azurerm_logic_app_workflow: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_logic_app_workflow")
	close({
		timeouts?: #timeouts

		// The Access Endpoint for the Logic App Workflow.
		access_endpoint?: string

		// The list of access endpoint IP addresses of connector.
		connector_endpoint_ip_addresses?: [...string]

		// The list of outgoing IP addresses of connector.
		connector_outbound_ip_addresses?: [...string]
		id?:                              string

		// The Azure Region in which the resource exists.
		location?: string
		identity?: [...close({
			identity_ids?: [...string]
			principal_id?: string
			tenant_id?:    string
			type?:         string
		})]

		// The ID of the integration account linked by this Logic App Workflow.
		logic_app_integration_account_id?: string

		// The name of the Logic App Workflow.
		name!: string

		// A map of Key-Value pairs.
		parameters?: [string]: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// The list of access endpoint IP addresses of workflow.
		workflow_endpoint_ip_addresses?: [...string]

		// The list of outgoing IP addresses of workflow.
		workflow_outbound_ip_addresses?: [...string]

		// The Schema used for this Logic App Workflow.
		workflow_schema?: string

		// The version of the Schema used for this Logic App Workflow.
		workflow_version?: string
	})

	#timeouts: close({read?: string})
}
