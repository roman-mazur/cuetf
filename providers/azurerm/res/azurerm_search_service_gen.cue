package res

import "list"

azurerm_search_service: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_search_service")
	close({
		identity?: matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		timeouts?: #timeouts

		// A list of inbound IPv4 addresses or CIDRs that are allowed to access the
		// Search Service. If the incoming IP request is from an IP address which is
		// not included in the `allowed_ips` it will be blocked by the Search Service's
		// firewall.
		allowed_ips?: [...string]

		// The response that the Search Service should return for requests that fail authentication.
		authentication_failure_mode?: string

		// Describes whether the Search Service is compliant or not with respect to
		// having non-customer encrypted resources. If a service has more than one
		// non-customer encrypted resource and `Enforcement` is `enabled` then the
		// service will be marked as `NonCompliant`. If all the resources are customer
		// encrypted, then the service will be marked as `Compliant`.
		customer_managed_key_encryption_compliance_status?: string

		// Whether the Search Service should enforce that non-customer resources are encrypted.
		customer_managed_key_enforcement_enabled?: bool

		// The endpoint used to connect to this Search Service.
		endpoint?: string

		// The hosting mode, which allows for High Density partitions (that allow for up
		// to 1000 indexes), should be supported.
		hosting_mode?: string
		id?:           string

		// Whether the Search Service allows authenticating using API Keys.
		local_authentication_enabled?: bool

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Search Service.
		name!: string

		// Whether to allow trusted Azure services to access a network restricted Search Service.
		network_rule_bypass_option?: string

		// The number of partitions which should be created. This field cannot be set
		// when using a `free` SKU ([see the Microsoft
		// documentation](https://learn.microsoft.com/azure/search/search-sku-tier)).
		partition_count?: number

		// The Primary Key used for Search Service Administration.
		primary_key?: string

		// Whether Public Network Access is allowed for this resource.
		public_network_access_enabled?: bool

		// The number of replicas which should be created for this Search Service. This
		// field cannot be set when using a `free` SKU ([see the Microsoft
		// documentation](https://learn.microsoft.com/azure/search/search-sku-tier)).
		replica_count?: number
		query_keys?: [...close({
			key?:  string
			name?: string
		})]

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The Secondary Key used for Search Service Administration.
		secondary_key?: string

		// The Semantic Search SKU which should be used for this Search Service.
		semantic_search_sku?: string

		// The SKU which should be used for this Search Service.
		sku!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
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
