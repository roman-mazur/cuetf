package res

azurerm_mongo_cluster_firewall_rule: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_mongo_cluster_firewall_rule")
	close({
		timeouts?: #timeouts

		// The end IP address of the Mongo Cluster Firewall Rule.
		end_ip_address!: string
		id?:             string

		// The ID of the Mongo Cluster.
		mongo_cluster_id!: string

		// The name of the Mongo Cluster Firewall Rule.
		name!: string

		// The start IP address of the Mongo Cluster Firewall Rule.
		start_ip_address!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
