package res

import "list"

azurerm_logic_app_workflow: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_logic_app_workflow")
	close({
		access_control?: matchN(1, [#access_control, list.MaxItems(1) & [...#access_control]])
		identity?:       matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		timeouts?:       #timeouts

		// The Access Endpoint for the Logic App Workflow.
		access_endpoint?: string

		// The list of access endpoint IP addresses of connector.
		connector_endpoint_ip_addresses?: [...string]

		// The list of outgoing IP addresses of connector.
		connector_outbound_ip_addresses?: [...string]

		// Whether the Logic App Workflow is enabled.
		enabled?: bool
		id?:      string

		// The ID of the Integration Service Environment to which this Logic App Workflow belongs.
		integration_service_environment_id?: string

		// The Azure Region in which to provision the resource.
		location!: string

		// The ID of the integration account linked by this Logic App Workflow.
		logic_app_integration_account_id?: string

		// The name of the Logic App Workflow.
		name!: string

		// A map of Key-Value pairs.
		parameters?: [string]: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The list of access endpoint IP addresses of workflow.
		workflow_endpoint_ip_addresses?: [...string]

		// The list of outgoing IP addresses of workflow.
		workflow_outbound_ip_addresses?: [...string]

		// A map of Key-Value pairs of the Parameter Definitions to use for this Logic
		// App Workflow. The key is the parameter name, and the value is a JSON encoded
		// string of the parameter definition (see:
		// <https://learn.microsoft.com/azure/logic-apps/logic-apps-workflow-definition-language#parameters>).
		workflow_parameters?: [string]: string

		// The Schema to use for this Logic App Workflow.
		workflow_schema?: string

		// The version of the Schema used for this Logic App Workflow.
		workflow_version?: string
	})

	#access_control: close({
		action?: matchN(1, [
			_#defs."/$defs/access_control/$defs/action",
			list.MaxItems(1) & [..._#defs."/$defs/access_control/$defs/action"],
		])
		content?: matchN(1, [
			_#defs."/$defs/access_control/$defs/content",
			list.MaxItems(1) & [..._#defs."/$defs/access_control/$defs/content"],
		])
		trigger?: matchN(1, [
			_#defs."/$defs/access_control/$defs/trigger",
			list.MaxItems(1) & [..._#defs."/$defs/access_control/$defs/trigger"],
		])
		workflow_management?: matchN(1, [
			_#defs."/$defs/access_control/$defs/workflow_management",
			list.MaxItems(1) & [..._#defs."/$defs/access_control/$defs/workflow_management"],
		])
	})

	#identity: close({
		// A set of User Assigned Managed Identity IDs to assign to this resource.
		identity_ids?: [...string]

		// The Principal ID associated with this Managed Service Identity.
		principal_id?: string

		// The Tenant ID associated with this Managed Service Identity.
		tenant_id?: string

		// The type of Managed Service Identity to configure on this resource.
		type!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/access_control/$defs/action": close({
		// A list of the allowed caller IP address ranges.
		allowed_caller_ip_address_range!: [...string]
	})

	_#defs: "/$defs/access_control/$defs/content": close({
		// A list of the allowed caller IP address ranges.
		allowed_caller_ip_address_range!: [...string]
	})

	_#defs: "/$defs/access_control/$defs/trigger": close({
		open_authentication_policy?: matchN(1, [
			_#defs."/$defs/access_control/$defs/trigger/$defs/open_authentication_policy",
			[..._#defs."/$defs/access_control/$defs/trigger/$defs/open_authentication_policy"],
		])

		// A list of the allowed caller IP address ranges.
		allowed_caller_ip_address_range?: [...string]
	})

	_#defs: "/$defs/access_control/$defs/trigger/$defs/open_authentication_policy": close({
		claim!: matchN(1, [
			_#defs."/$defs/access_control/$defs/trigger/$defs/open_authentication_policy/$defs/claim",
			list.MinItems(1) & [
				..._#defs."/$defs/access_control/$defs/trigger/$defs/open_authentication_policy/$defs/claim"
			],
		])

		// The OAuth policy name for the Logic App Workflow.
		name!: string
	})

	_#defs: "/$defs/access_control/$defs/trigger/$defs/open_authentication_policy/$defs/claim": close({
		// The name of the OAuth policy claim for the Logic App Workflow.
		name!: string

		// The value of the OAuth policy claim for the Logic App Workflow.
		value!: string
	})

	_#defs: "/$defs/access_control/$defs/workflow_management": close({
		// A list of the allowed caller IP address ranges.
		allowed_caller_ip_address_range!: [...string]
	})
}
