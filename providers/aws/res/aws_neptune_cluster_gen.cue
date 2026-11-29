package res

import "list"

aws_neptune_cluster: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_neptune_cluster")
	close({
		serverless_v2_scaling_configuration?: matchN(1, [
			#serverless_v2_scaling_configuration,
			list.MaxItems(1) & [...#serverless_v2_scaling_configuration],
		])
		timeouts?:                    #timeouts
		allow_major_version_upgrade?: bool

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:                                string
		apply_immediately?:                     bool
		arn?:                                   string
		availability_zones?:                    [...string]
		backup_retention_period?:               number
		cluster_identifier?:                    string
		cluster_identifier_prefix?:             string
		cluster_members?:                       [...string]
		cluster_resource_id?:                   string
		copy_tags_to_snapshot?:                 bool
		deletion_protection?:                   bool
		enable_cloudwatch_logs_exports?:        [...string]
		endpoint?:                              string
		engine?:                                string
		engine_version?:                        string
		final_snapshot_identifier?:             string
		global_cluster_identifier?:             string
		hosted_zone_id?:                        string
		iam_database_authentication_enabled?:   bool
		iam_roles?:                             [...string]
		id?:                                    string
		kms_key_arn?:                           string
		neptune_cluster_parameter_group_name?:  string
		neptune_instance_parameter_group_name?: string
		neptune_subnet_group_name?:             string
		network_type?:                          string
		port?:                                  number
		preferred_backup_window?:               string
		preferred_maintenance_window?:          string
		reader_endpoint?:                       string
		replication_source_identifier?:         string
		skip_final_snapshot?:                   bool
		snapshot_identifier?:                   string
		storage_encrypted?:                     bool
		storage_type?:                          string
		tags?: [string]:     string
		tags_all?: [string]: string
		vpc_security_group_ids?: [...string]
	})

	#serverless_v2_scaling_configuration: close({
		max_capacity?: number
		min_capacity?: number
	})

	#timeouts: close({
		create?: string
		delete?: string
		update?: string
	})
}
