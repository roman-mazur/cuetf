package res

import "list"

azurerm_monitor_action_group: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_monitor_action_group")
	close({
		arm_role_receiver?:           matchN(1, [#arm_role_receiver, [...#arm_role_receiver]])
		automation_runbook_receiver?: matchN(1, [#automation_runbook_receiver, [...#automation_runbook_receiver]])
		azure_app_push_receiver?:     matchN(1, [#azure_app_push_receiver, [...#azure_app_push_receiver]])
		azure_function_receiver?:     matchN(1, [#azure_function_receiver, [...#azure_function_receiver]])
		email_receiver?:              matchN(1, [#email_receiver, [...#email_receiver]])
		event_hub_receiver?:          matchN(1, [#event_hub_receiver, [...#event_hub_receiver]])
		itsm_receiver?:               matchN(1, [#itsm_receiver, [...#itsm_receiver]])
		logic_app_receiver?:          matchN(1, [#logic_app_receiver, [...#logic_app_receiver]])
		sms_receiver?:                matchN(1, [#sms_receiver, [...#sms_receiver]])
		timeouts?:                    #timeouts
		voice_receiver?:              matchN(1, [#voice_receiver, [...#voice_receiver]])
		webhook_receiver?:            matchN(1, [#webhook_receiver, [...#webhook_receiver]])

		// Whether this action group is enabled. If an action group is not enabled, then
		// none of its receivers will receive communications.
		enabled?: bool
		id?:      string

		// The Azure Region where the Action Group should exist.
		location?: string

		// The name of the Action Group.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The short name of the action group. This will be used in SMS messages.
		short_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#arm_role_receiver: close({
		// The name of the ARM role receiver.
		name!: string

		// The arm role ID.
		role_id!: string

		// Enables or disables the common alert schema.
		use_common_alert_schema?: bool
	})

	#automation_runbook_receiver: close({
		// The Automation Account ID which holds this runbook and authenticates to Azure resources.
		automation_account_id!: string

		// Whether this instance is global runbook.
		is_global_runbook!: bool

		// The name of the Automation Runbook receiver.
		name!: string

		// The name for this runbook.
		runbook_name!: string

		// The URI where webhooks should be sent.
		service_uri!: string

		// Enables or disables the common alert schema.
		use_common_alert_schema?: bool

		// The resource ID for webhook linked to this runbook.
		webhook_resource_id!: string
	})

	#azure_app_push_receiver: close({
		// The email address of the user signed into the mobile app who will receive
		// push notifications from this receiver.
		email_address!: string

		// The name of the Azure app push receiver.
		name!: string
	})

	#azure_function_receiver: close({
		// The Azure resource ID of the Function App.
		function_app_resource_id!: string

		// The function name in the Function App.
		function_name!: string

		// The HTTP trigger URL where HTTP request sent to.
		http_trigger_url!: string

		// The name of the Azure Function receiver.
		name!: string

		// Enables or disables the common alert schema.
		use_common_alert_schema?: bool
	})

	#email_receiver: close({
		// The email address of this receiver.
		email_address!: string

		// The name of the email receiver. Names must be unique (case-insensitive)
		// across all receivers within an action group.
		name!: string

		// Enables or disables the common alert schema.
		use_common_alert_schema?: bool
	})

	#event_hub_receiver: close({
		// The name of the specific Event Hub queue.
		event_hub_name!: string

		// The namespace name of the Event Hub.
		event_hub_namespace!: string

		// The name of the EventHub Receiver, must be unique within action group.
		name!: string

		// The ID for the subscription containing this Event Hub.
		subscription_id?: string

		// The Tenant ID for the subscription containing this Event Hub.
		tenant_id?: string

		// Whether to use common alert schema.
		use_common_alert_schema?: bool
	})

	#itsm_receiver: close({
		// The unique connection identifier of the ITSM connection.
		connection_id!: string

		// The name of the ITSM receiver.
		name!: string

		// The region of the workspace.
		region!: string

		// A JSON blob for the configurations of the ITSM action.
		// CreateMultipleWorkItems option will be part of this blob as well.
		ticket_configuration!: string

		// The Azure Log Analytics Workspace ID where this connection is defined. Format
		// is `<subscription id>|<workspace id>`, for example
		// `00000000-0000-0000-0000-000000000000|00000000-0000-0000-0000-000000000000`.
		workspace_id!: string
	})

	#logic_app_receiver: close({
		// The callback URL where HTTP request sent to.
		callback_url!: string

		// The name of the Logic App receiver.
		name!: string

		// The Azure resource ID of the Logic App.
		resource_id!: string

		// Enables or disables the common alert schema.
		use_common_alert_schema?: bool
	})

	#sms_receiver: close({
		// The country code of the SMS receiver.
		country_code!: string

		// The name of the SMS receiver. Names must be unique (case-insensitive) across
		// all receivers within an action group.
		name!: string

		// The phone number of the SMS receiver.
		phone_number!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	#voice_receiver: close({
		// The country code of the voice receiver.
		country_code!: string

		// The name of the voice receiver.
		name!: string

		// The phone number of the voice receiver.
		phone_number!: string
	})

	#webhook_receiver: close({
		aad_auth?: matchN(1, [
			_#defs."/$defs/webhook_receiver/$defs/aad_auth",
			list.MaxItems(1) & [..._#defs."/$defs/webhook_receiver/$defs/aad_auth"],
		])

		// The name of the webhook receiver. Names must be unique (case-insensitive)
		// across all receivers within an action group.
		name!: string

		// The URI where webhooks should be sent.
		service_uri!: string

		// Enables or disables the common alert schema.
		use_common_alert_schema?: bool
	})

	_#defs: "/$defs/webhook_receiver/$defs/aad_auth": close({
		// The identifier URI for AAD auth.
		identifier_uri?: string

		// The webhook application object ID for AAD auth.
		object_id!: string

		// The tenant ID for AAD auth.
		tenant_id?: string
	})
}
