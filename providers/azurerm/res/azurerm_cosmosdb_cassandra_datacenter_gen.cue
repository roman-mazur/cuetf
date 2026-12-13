package res

azurerm_cosmosdb_cassandra_datacenter: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_cosmosdb_cassandra_datacenter")
	close({
		timeouts?: #timeouts

		// Whether Availability Zones are enabled.
		availability_zones_enabled?: bool

		// The key URI of the customer key to use for the encryption of the backup Storage Account.
		backup_storage_customer_key_uri?: string

		// The fragment of the cassandra.yaml configuration file to be included in the
		// cassandra.yaml for all nodes in this Cassandra Datacenter. The fragment
		// should be Base64 encoded and only a subset of keys is allowed.
		base64_encoded_yaml_fragment?: string

		// The ID of the Cassandra Cluster.
		cassandra_cluster_id!: string

		// The ID of the delegated management subnet for this Cassandra Datacenter.
		delegated_management_subnet_id!: string

		// The number of p30 disks that are attached to each node.
		disk_count?: number

		// The Disk SKU that is used for this Cassandra Datacenter.
		disk_sku?: string
		id?:       string

		// The Azure Region in which to provision the resource.
		location!: string

		// The key URI of the customer key to use for the encryption of the Managed Disk.
		managed_disk_customer_key_uri?: string

		// The name which should be used for this Cassandra Datacenter.
		name!: string

		// The number of nodes the Cassandra Datacenter should have. The number should
		// be equal or greater than `3`.
		node_count?: number

		// A list of IP Address for the seed nodes in this Cassandra Datacenter.
		seed_node_ip_addresses?: [...string]

		// The selected SKU.
		sku_name?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
