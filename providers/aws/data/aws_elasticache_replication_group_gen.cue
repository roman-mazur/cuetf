package data

aws_elasticache_replication_group: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/aws_elasticache_replication_group")
	close({
		arn?:                            string
		auth_token_enabled?:             bool
		automatic_failover_enabled?:     bool
		cluster_mode?:                   string
		configuration_endpoint_address?: string
		description?:                    string
		id?:                             string
		log_delivery_configuration?: [...close({
			destination?:      string
			destination_type?: string
			log_format?:       string
			log_type?:         string
		})]
		member_clusters?:  [...string]
		multi_az_enabled?: bool
		node_group_configuration?: [...close({
			node_group_id?:              string
			primary_availability_zone?:  string
			primary_outpost_arn?:        string
			replica_availability_zones?: [...string]
			replica_count?:              number
			replica_outpost_arns?:       [...string]
			slots?:                      string
		})]
		node_type?:                string
		num_cache_clusters?:       number
		num_node_groups?:          number
		port?:                     number
		primary_endpoint_address?: string
		reader_endpoint_address?:  string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:                   string
		replicas_per_node_group?:  number
		replication_group_id!:     string
		snapshot_retention_limit?: number
		snapshot_window?:          string
	})
}
