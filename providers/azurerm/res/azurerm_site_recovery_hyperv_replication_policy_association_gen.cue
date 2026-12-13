package res

azurerm_site_recovery_hyperv_replication_policy_association: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_site_recovery_hyperv_replication_policy_association")
	close({
		timeouts?: #timeouts

		// The ID of the HyperV site to which the policy should be associated.
		hyperv_site_id!: string
		id?:             string

		// The name of the replication policy association.
		name!: string

		// The ID of the HyperV replication policy which to be associated.
		policy_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
