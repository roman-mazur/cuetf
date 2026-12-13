package res

import "list"

azurerm_new_relic_monitor: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_new_relic_monitor")
	close({
		identity?: matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		plan!:     matchN(1, [#plan, list.MaxItems(1) & list.MinItems(1) & [...#plan]])
		timeouts?: #timeouts
		user!:     matchN(1, [#user, list.MaxItems(1) & list.MinItems(1) & [...#user]])

		// The source of account creation.
		account_creation_source?: string

		// The account ID.
		account_id?: string
		id?:         string

		// The ingestion key of account.
		ingestion_key?: string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Azure Native New Relic Monitor.
		name!: string

		// The source of org creation.
		org_creation_source?: string

		// The organization ID.
		organization_id?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The user ID.
		user_id?: string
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
		// The billing cycles.
		billing_cycle?: string

		// The date when plan was applied.
		effective_date!: string

		// The plan ID published by NewRelic.
		plan_id?: string

		// The usage type.
		usage_type?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})

	#user: close({
		// The user Email.
		email!: string

		// The first name.
		first_name!: string

		// The last name.
		last_name!: string

		// The contact phone number.
		phone_number!: string
	})
}
