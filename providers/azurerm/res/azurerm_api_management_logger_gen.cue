package res

import "list"

azurerm_api_management_logger: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_api_management_logger")
	close({
		application_insights?: matchN(1, [#application_insights, list.MaxItems(1) & [...#application_insights]])
		eventhub?:             matchN(1, [#eventhub, list.MaxItems(1) & [...#eventhub]])
		timeouts?:             #timeouts
		api_management_name!:  string

		// Whether records should be buffered in the Logger before publishing.
		buffered?: bool

		// A description of this Logger.
		description?: string

		// The name of this Logger, which must be unique within the API Management Service.
		name!: string
		id?:   string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The target resource ID which will be linked in the API-Management portal page.
		resource_id?: string
	})

	#application_insights: close({
		// The connection string of Application Insights.
		connection_string?: string

		// The Client ID of the User Assigned Identity, or `SystemAssigned` to use the
		// System Assigned Identity, that has the "Monitoring Metrics Publisher" role
		// on the target Application Insights resource.
		identity_client_id?: string

		// The instrumentation key used to push data to Application Insights.
		instrumentation_key?: string
	})

	#eventhub: close({
		// The connection string of an EventHub Namespace.
		connection_string?: string

		// The endpoint address of an EventHub Namespace.
		endpoint_uri?: string

		// The name of an EventHub.
		name!: string

		// The Client ID of the User Assigned Identity with the "Azure Event Hubs Data
		// Sender" role to the target EventHub Namespace. If not specified the System
		// Assigned Identity will be used.
		user_assigned_identity_client_id?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
