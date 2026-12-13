package res

azurerm_management_group: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_management_group")
	close({
		timeouts?: #timeouts

		// A friendly name for this Management Group. If not specified, this will be the same as the `name`.
		display_name?: string
		id?:           string

		// The name or UUID for this Management Group, which needs to be unique across
		// your tenant. A new UUID will be generated if not provided.
		name?: string

		// The ID of the Parent Management Group.
		parent_management_group_id?: string

		// A list of Subscription GUIDs which should be assigned to the Management Group.
		subscription_ids?: [...string]

		// The Management Group ID with the Tenant ID prefix.
		tenant_scoped_id?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
