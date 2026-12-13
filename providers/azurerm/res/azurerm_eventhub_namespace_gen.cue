package res

import "list"

azurerm_eventhub_namespace: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_eventhub_namespace")
	close({
		identity?: matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		timeouts?: #timeouts

		// Whether Auto Inflate is enabled for the EventHub Namespace.
		auto_inflate_enabled?: bool

		// The Capacity / Throughput Units for a `Standard` SKU namespace.
		capacity?: number

		// The ID of the EventHub Dedicated Cluster where this Namespace should be created.
		dedicated_cluster_id?: string

		// The primary connection string for the authorization rule `RootManageSharedAccessKey`.
		default_primary_connection_string?: string

		// The alias of the primary connection string for the authorization rule
		// `RootManageSharedAccessKey`, which is generated when disaster recovery is
		// enabled.
		default_primary_connection_string_alias?: string

		// The primary access key for the authorization rule `RootManageSharedAccessKey`.
		default_primary_key?: string

		// The secondary connection string for the authorization rule `RootManageSharedAccessKey`.
		default_secondary_connection_string?: string

		// The alias of the secondary connection string for the authorization rule
		// `RootManageSharedAccessKey`, which is generated when disaster recovery is
		// enabled.
		default_secondary_connection_string_alias?: string

		// The secondary access key for the authorization rule `RootManageSharedAccessKey`.
		default_secondary_key?: string
		id?:                    string

		// Whether SAS authentication is enabled for the EventHub Namespace.
		local_authentication_enabled?: bool

		// The Azure Region in which to provision the resource.
		location!: string

		// The maximum number of throughput units when Auto Inflate is Enabled.
		maximum_throughput_units?: number

		// The minimum supported TLS version for this EventHub Namespace.
		minimum_tls_version?: string

		// The name of the EventHub Namespace resource.
		name!: string

		// Whether public network access is enabled for the EventHub Namespace.
		public_network_access_enabled?: bool
		network_rulesets?: [...close({
			default_action?: string
			ip_rule?: [...close({
				action?:  string
				ip_mask?: string
			})]
			public_network_access_enabled?:  bool
			trusted_service_access_enabled?: bool
			virtual_network_rule?: [...close({
				ignore_missing_virtual_network_service_endpoint?: bool
				subnet_id?:                                       string
			})]
		})]

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// Which tier to use. Setting this field to `Premium` will force the creation of a new resource.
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
