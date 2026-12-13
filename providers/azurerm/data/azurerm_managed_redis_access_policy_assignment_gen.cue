package data

azurerm_managed_redis_access_policy_assignment: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_managed_redis_access_policy_assignment")
	close({
		timeouts?: #timeouts
		id?:       string

		// The name of the Managed Redis instance.
		managed_redis_name!: string

		// The object ID of the Azure Active Directory user, group, Service Principal, or Managed Identity.
		object_id!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string
	})

	#timeouts: close({read?: string})
}
