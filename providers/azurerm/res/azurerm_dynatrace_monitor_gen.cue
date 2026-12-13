package res

import "list"

azurerm_dynatrace_monitor: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_dynatrace_monitor")
	close({
		environment_properties?: matchN(1, [#environment_properties, [...#environment_properties]])
		identity!:               matchN(1, [#identity, list.MaxItems(1) & list.MinItems(1) & [...#identity]])
		plan!:                   matchN(1, [#plan, list.MaxItems(1) & list.MinItems(1) & [...#plan]])
		timeouts?:               #timeouts
		user!:                   matchN(1, [#user, list.MaxItems(1) & list.MinItems(1) & [...#user]])
		id?:                     string

		// The Azure Region in which to provision the resource.
		location!: string

		// Flag specifying the Marketplace Subscription Status of the resource. If
		// payment is not made in time, the resource will go in Suspended state.
		marketplace_subscription!: string

		// Flag specifying if the resource monitoring is enabled or disabled.
		monitoring_enabled?: bool

		// Name of the Dynatrace monitor.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#environment_properties: close({
		environment_info!: matchN(1, [
			_#defs."/$defs/environment_properties/$defs/environment_info",
			list.MinItems(1) & [..._#defs."/$defs/environment_properties/$defs/environment_info"],
		])
	})

	#identity: close({
		// The Principal ID associated with this Managed Service Identity.
		principal_id?: string

		// The Tenant ID associated with this Managed Service Identity.
		tenant_id?: string

		// The type of Managed Service Identity to configure on this resource.
		type!: string
	})

	#plan: close({
		// Different billing cycles.
		billing_cycle?: string

		// Date when plan was applied.
		effective_date?: string

		// Plan ID as published by Dynatrace.
		plan!: string

		// Different usage type.
		usage_type?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	#user: close({
		// Country of the user.
		country?: string

		// Email of the user used by Dynatrace for contacting them if needed.
		email!: string

		// First name of the user.
		first_name!: string

		// Last name of the user.
		last_name!: string

		// Phone number of the user by Dynatrace for contacting them if needed.
		phone_number?: string
	})

	_#defs: "/$defs/environment_properties/$defs/environment_info": close({
		// The ID of the Dynatrace environment to be created.
		environment_id!: string
	})
}
