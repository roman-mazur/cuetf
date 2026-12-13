package res

import "list"

azurerm_container_registry: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_container_registry")
	close({
		georeplications?: matchN(1, [#georeplications, [...#georeplications]])
		identity?:        matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		timeouts?:        #timeouts

		// Whether the admin user is enabled.
		admin_enabled?: bool

		// The Password associated with the Container Registry Admin account - if the
		// admin account is enabled.
		admin_password?: string

		// The Username associated with the Container Registry Admin account - if the
		// admin account is enabled.
		admin_username?: string

		// Whether to allow anonymous (unauthenticated) pull access to this Container
		// Registry. This is only supported on resources with the `Standard` or
		// `Premium` SKU.
		anonymous_pull_enabled?: bool

		// Whether to use Azure Resource Manager audience token for this Container Registry.
		azuread_authentication_as_arm_policy_enabled?: bool

		// Whether to enable dedicated data endpoints for this Container Registry. This
		// is only supported on resources with the `Premium` SKU.
		data_endpoint_enabled?: bool

		// A set of data endpoint hostnames associated with the container registry if
		// data endpoints are enabled.
		data_endpoint_host_names?: [...string]
		encryption?: [...close({
			identity_client_id?: string
			key_vault_key_id?:   string
		})]

		// Boolean value that indicates whether export policy is enabled. To set it to
		// `false`, make sure the `public_network_access_enabled` is also set to
		// `false`.
		export_policy_enabled?: bool

		// The Azure Region in which to provision the resource.
		location!: string
		id?:       string

		// The URL that can be used to log into the container registry.
		login_server?: string

		// The name of the Container Registry. Only Alphanumeric characters allowed.
		name!: string

		// Whether to allow Container Registry Tasks to access a network-restricted Container Registry.
		network_rule_bypass_for_tasks_enabled?: bool

		// Whether to allow trusted Azure services to access a network-restricted Container Registry.
		network_rule_bypass_option?: string

		// Whether public network access is allowed for the container registry.
		public_network_access_enabled?: bool

		// Boolean value that indicates whether quarantine policy is enabled.
		quarantine_policy_enabled?: bool
		network_rule_set?: [...close({
			default_action?: string
			ip_rule?: [...close({
				action?:   string
				ip_range?: string
			})]
		})]

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The number of days to retain an untagged manifest after which it gets purged.
		retention_policy_in_days?: number

		// The Role Assignment mode of this Container Registry.
		role_assignment_mode?: string

		// The SKU name of the container registry.
		sku!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// Whether zone redundancy is enabled for this Container Registry.
		zone_redundancy_enabled?: bool
	})

	#georeplications: close({
		// Whether this geo-replicated location participates in global endpoint routing
		// for the Container Registry's geo-replicated login server.
		global_endpoint_routing_enabled!: bool

		// The Azure Region in which to provision the resource.
		location!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// Whether zone redundancy is enabled for this replication location.
		zone_redundancy_enabled?: bool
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
