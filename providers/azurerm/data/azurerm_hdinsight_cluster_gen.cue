package data

azurerm_hdinsight_cluster: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_hdinsight_cluster")
	close({
		timeouts?: #timeouts

		// The HDInsight Cluster ID.
		cluster_id?: string

		// The version of HDInsights which is used on this HDInsight Cluster.
		cluster_version?: string

		// A map of versions of software used on this HDInsights Cluster.
		component_versions?: [string]: string

		// The SSH Endpoint of the Edge Node for this HDInsight Cluster, if an Edge Node exists.
		edge_ssh_endpoint?: string
		gateway?: [...close({
			enabled?:  bool
			password?: string
			username?: string
		})]

		// The HTTPS Endpoint for this HDInsight Cluster.
		https_endpoint?: string

		// The Kafka Rest Proxy Endpoint for this HDInsight Cluster.
		kafka_rest_proxy_endpoint?: string
		id?:                        string

		// The kind of HDInsight Cluster this is, such as a Spark or Storm cluster.
		kind?: string

		// The Azure Region in which the resource exists.
		location?: string

		// The name of this HDInsight Cluster.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The SSH Endpoint for this HDInsight Cluster.
		ssh_endpoint?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// The SKU / Tier of this HDInsight Cluster.
		tier?: string

		// The minimal supported TLS version.
		tls_min_version?: string
	})

	#timeouts: close({read?: string})
}
