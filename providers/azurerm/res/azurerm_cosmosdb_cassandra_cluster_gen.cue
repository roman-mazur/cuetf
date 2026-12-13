package res

import "list"

azurerm_cosmosdb_cassandra_cluster: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_cosmosdb_cassandra_cluster")
	close({
		identity?: matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		timeouts?: #timeouts

		// The authentication method that is used to authenticate clients.
		authentication_method?: string

		// A list of TLS certificates that is used to authorize client connecting to the Cassandra Cluster.
		client_certificate_pems?: [...string]

		// The initial admin password for this Cassandra Cluster.
		default_admin_password!: string

		// The ID of the delegated management subnet for this Cassandra Cluster.
		delegated_management_subnet_id!: string

		// A list of TLS certificates that is used to authorize gossip from unmanaged Cassandra Data Center.
		external_gossip_certificate_pems?: [...string]

		// A list of IP Addresses of the seed nodes in unmanaged the Cassandra Data
		// Center which will be added to the seed node lists of all managed nodes.
		external_seed_node_ip_addresses?: [...string]

		// The number of hours to wait between taking a backup of the Cassandra Cluster.
		hours_between_backups?: number
		id?:                    string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Cassandra Cluster.
		name!: string

		// Whether the automatic repair is enabled on the Cassandra Cluster.
		repair_enabled?: bool

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The version of Cassandra what the Cluster converges to run.
		version?: string
	})

	#identity: close({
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
