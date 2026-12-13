package data

azurerm_healthcare_service: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_healthcare_service")
	close({
		timeouts?:                 #timeouts
		access_policy_object_ids?: [...string]

		// The versionless Key Vault Key ID for CMK encryption of the backing database.
		cosmosdb_key_vault_key_versionless_id?: string
		authentication_configuration?: [...close({
			audience?:            string
			authority?:           string
			smart_proxy_enabled?: bool
		})]

		// The provisioned throughput for the backing database.
		cosmosdb_throughput?: number
		cors_configuration?: [...close({
			allow_credentials?:  bool
			allowed_headers?:    [...string]
			allowed_methods?:    [...string]
			allowed_origins?:    [...string]
			max_age_in_seconds?: number
		})]

		// The type of the service.
		kind?: string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Healthcare Service.
		name!: string
		id?:   string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
