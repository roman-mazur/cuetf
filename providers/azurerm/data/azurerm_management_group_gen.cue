package data

azurerm_management_group: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_management_group")
	close({
		timeouts?: #timeouts

		// A list of Management Group IDs which directly or indirectly belong to this Management Group.
		all_management_group_ids?: [...string]

		// A list of Subscription IDs which are assigned to this Management Group or its
		// children Management Groups.
		all_subscription_ids?: [...string]

		// The display name of this Management Group.
		display_name?: string
		id?:           string

		// A list of Management Group IDs which directly belong to this Management Group.
		management_group_ids?: [...string]

		// The name or UUID of this Management Group.
		name?: string

		// The ID of any Parent Management Group.
		parent_management_group_id?: string

		// A list of Subscription IDs which are directly assigned to this Management Group.
		subscription_ids?: [...string]

		// The Management Group ID with the Tenant ID prefix.
		tenant_scoped_id?: string
	})

	#timeouts: close({read?: string})
}
