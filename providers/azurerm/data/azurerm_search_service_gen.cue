package data

azurerm_search_service: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_search_service")
	close({
		timeouts?: #timeouts

		// Describes whether the Search Service is compliant or not with respect to
		// having non-customer encrypted resources. If a service has more than one
		// non-customer encrypted resource and `Enforcement` is `enabled` then the
		// service will be marked as `NonCompliant`. If all the resources are customer
		// encrypted, then the service will be marked as `Compliant`.
		customer_managed_key_encryption_compliance_status?: string

		// The endpoint used to connect to this Search Service.
		endpoint?: string
		id?:       string

		// The name of the Search Service.
		name!: string
		identity?: [...close({
			identity_ids?: [...string]
			principal_id?: string
			tenant_id?:    string
			type?:         string
		})]

		// The number of partitions which have been created.
		partition_count?: number

		// The Primary Key used for Search Service Administration.
		primary_key?: string

		// Whether public network access is enabled for this resource.
		public_network_access_enabled?: bool

		// The number of replicas which have been created.
		replica_count?: number

		// The name of the resource group in which the resource is located.
		resource_group_name!: string
		query_keys?: [...close({
			key?:  string
			name?: string
		})]

		// The Secondary Key used for Search Service Administration.
		secondary_key?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
