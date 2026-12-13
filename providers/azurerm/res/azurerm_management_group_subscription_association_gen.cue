package res

azurerm_management_group_subscription_association: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_management_group_subscription_association")
	close({
		timeouts?: #timeouts
		id?:       string

		// The ID of the Management Group to associate the Subscription with.
		management_group_id!: string

		// The ID of the Subscription to be associated with the Management Group.
		subscription_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
