package res

import "list"

azurerm_blueprint_assignment: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_blueprint_assignment")
	close({
		identity!: matchN(1, [#identity, list.MaxItems(1) & list.MinItems(1) & [...#identity]])
		timeouts?: #timeouts

		// The name of the blueprint assigned.
		blueprint_name?: string

		// The Description on the Blueprint.
		description?: string

		// The display name of the blueprint.
		display_name?: string
		id?:           string

		// The Azure Region in which to provision the resource.
		location!: string

		// A list of up to 200 actions that are permitted to bypass the locks applied by the Blueprint.
		lock_exclude_actions?: [...string]

		// A list of up to 5 Principal IDs that are permitted to bypass the locks applied by the Blueprint.
		lock_exclude_principals?: [...string]

		// The locking mode of the Blueprint Assignment. One of `None` (Default),
		// `AllResourcesReadOnly`, or `AllResourcesDoNotDelete`.
		lock_mode?: string

		// The name of the Blueprint Assignment.
		name!: string

		// A JSON string to supply Blueprint Assignment parameter values.
		parameter_values?: string

		// A JSON string to supply the Blueprint Resource Group information.
		resource_groups?: string

		// The Subscription ID the Blueprint Published Version is to be applied to.
		target_subscription_id!: string

		// The ID of the Published Version of the blueprint to be assigned.
		version_id!: string
		type?:       string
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
}
