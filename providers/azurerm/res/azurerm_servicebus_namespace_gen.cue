package res

import "list"

azurerm_servicebus_namespace: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_servicebus_namespace")
	close({
		customer_managed_key?: matchN(1, [#customer_managed_key, list.MaxItems(1) & [...#customer_managed_key]])
		identity?:             matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		network_rule_set?:     matchN(1, [#network_rule_set, list.MaxItems(1) & [...#network_rule_set]])
		timeouts?:             #timeouts

		// The capacity. When `sku` is `Premium`, capacity can be `1`, `2`, `4`, `8` or
		// `16`. When `sku` is `Basic` or `Standard`, capacity can be `0` only.
		capacity?:                          number
		default_primary_connection_string?: string

		// The URL to access the Service Bus Namespace.
		endpoint?:            string
		default_primary_key?: string

		// Whether SAS authentication is enabled for the Service Bus namespace.
		local_auth_enabled?:                  bool
		default_secondary_connection_string?: string

		// The Azure Region in which to provision the resource.
		location!:              string
		default_secondary_key?: string

		// The minimum supported TLS version for this Service Bus Namespace.
		minimum_tls_version?: string

		// The name of the Service Bus Namespace resource.
		name!: string
		id?:   string

		// The number of messaging partitions. Only valid when `sku` is `Premium` and
		// the minimum number is `1`.
		premium_messaging_partitions?: number

		// Whether public network access is enabled for the Service Bus Namespace.
		public_network_access_enabled?: bool

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// Which tier to use. Setting this field to `Premium` will force the creation of a new resource.
		sku!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#customer_managed_key: close({
		// The ID of the User Assigned Identity that has access to the key.
		identity_id!: string

		// Used to specify whether to enable Infrastructure Encryption (Double Encryption).
		infrastructure_encryption_enabled?: bool

		// The ID of the Key Vault Key which should be used to encrypt the data in this
		// Service Bus Namespace.
		key_vault_key_id!: string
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

	#network_rule_set: close({
		network_rules?: matchN(1, [
			_#defs."/$defs/network_rule_set/$defs/network_rules",
			[..._#defs."/$defs/network_rule_set/$defs/network_rules"],
		])

		// The default action for the Network Rule Set.
		default_action?: string

		// One or more IP Addresses, or CIDR Blocks which should be able to access the
		// Service Bus Namespace.
		ip_rules?: [...string]

		// Whether to allow traffic over public network.
		public_network_access_enabled?: bool

		// Whether Azure Services that are known and trusted for this resource type are
		// allowed to bypass the firewall configuration. See [Trusted Microsoft
		// Services](https://github.com/MicrosoftDocs/azure-docs/blob/master/articles/service-bus-messaging/includes/service-bus-trusted-services.md).
		trusted_services_allowed?: bool
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/network_rule_set/$defs/network_rules": close({
		// Whether the Service Bus Namespace Network Rule Set ignores missing Virtual
		// Network Service Endpoint options in the Subnet.
		ignore_missing_vnet_service_endpoint?: bool

		// The Subnet ID which should be able to access this Service Bus Namespace.
		subnet_id!: string
	})
}
