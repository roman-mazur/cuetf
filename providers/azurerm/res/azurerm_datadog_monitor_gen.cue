package res

import "list"

azurerm_datadog_monitor: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_datadog_monitor")
	close({
		datadog_organization!: matchN(1, [
			#datadog_organization,
			list.MaxItems(1) & list.MinItems(1) & [...#datadog_organization],
		])
		identity?: matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		timeouts?: #timeouts
		user!:     matchN(1, [#user, list.MaxItems(1) & list.MinItems(1) & [...#user]])
		id?:       string

		// The Azure Region in which to provision the resource.
		location!: string

		// Flag specifying the Marketplace Subscription Status of the resource. If
		// payment is not made in time, the resource will go in Suspended state.
		marketplace_subscription_status?: string

		// Whether monitoring is enabled.
		monitoring_enabled?: bool

		// The name of the user that will be associated with the Datadog Monitor.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The name which should be used for this SKU.
		sku_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#datadog_organization: close({
		// API key associated to the Datadog organization.
		api_key!: string

		// Application key associated to the Datadog organization.
		application_key!: string

		// The ID of the enterprise_app.
		enterprise_app_id?: string
		id?:                string

		// The auth code used to linking to an existing Datadog organization.
		linking_auth_code?: string

		// The ID of the linking_client.
		linking_client_id?: string
		name?:              string

		// The redirect URI for linking.
		redirect_uri?: string
	})

	#identity: close({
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

	#user: close({
		// Email of the user used by Datadog for contacting them if needed.
		email!: string

		// The name which should be used for this user_info.
		name!: string

		// Phone number of the user used by Datadog for contacting them if needed.
		phone_number?: string
	})
}
