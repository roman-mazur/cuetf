package res

azurerm_site_recovery_vmware_replication_policy_association: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_site_recovery_vmware_replication_policy_association")
	close({
		timeouts?: #timeouts
		id?:       string

		// The name of the replication policy association.
		name!: string

		// The ID of the VMWare replication policy which to be associated.
		policy_id!: string

		// The ID of the Recovery Service Vault to which the policy should be associated.
		recovery_vault_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
