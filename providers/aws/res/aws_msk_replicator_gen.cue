package res

import "list"

aws_msk_replicator: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_msk_replicator")
	close({
		kafka_cluster!: matchN(1, [#kafka_cluster, list.MaxItems(2) & list.MinItems(2) & [...#kafka_cluster]])
		log_delivery?:  matchN(1, [#log_delivery, list.MaxItems(1) & [...#log_delivery]])
		replication_info_list!: matchN(1, [
			#replication_info_list,
			list.MaxItems(1) & list.MinItems(1) & [...#replication_info_list],
		])
		timeouts?: #timeouts
		arn?:      string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:                     string
		current_version?:            string
		description?:                string
		id?:                         string
		replicator_name!:            string
		service_execution_role_arn!: string
		tags?: [string]:     string
		tags_all?: [string]: string
	})

	#kafka_cluster: close({
		amazon_msk_cluster?: matchN(1, [
			_#defs."/$defs/kafka_cluster/$defs/amazon_msk_cluster",
			list.MaxItems(1) & [..._#defs."/$defs/kafka_cluster/$defs/amazon_msk_cluster"],
		])
		apache_kafka_cluster?: matchN(1, [
			_#defs."/$defs/kafka_cluster/$defs/apache_kafka_cluster",
			list.MaxItems(1) & [..._#defs."/$defs/kafka_cluster/$defs/apache_kafka_cluster"],
		])
		client_authentication?: matchN(1, [
			_#defs."/$defs/kafka_cluster/$defs/client_authentication",
			list.MaxItems(1) & [..._#defs."/$defs/kafka_cluster/$defs/client_authentication"],
		])
		encryption_in_transit?: matchN(1, [
			_#defs."/$defs/kafka_cluster/$defs/encryption_in_transit",
			list.MaxItems(1) & [..._#defs."/$defs/kafka_cluster/$defs/encryption_in_transit"],
		])
		vpc_config?: matchN(1, [
			_#defs."/$defs/kafka_cluster/$defs/vpc_config",
			list.MaxItems(1) & [..._#defs."/$defs/kafka_cluster/$defs/vpc_config"],
		])
	})

	#log_delivery: close({
		replicator_log_delivery?: matchN(1, [
			_#defs."/$defs/log_delivery/$defs/replicator_log_delivery",
			list.MaxItems(1) & [..._#defs."/$defs/log_delivery/$defs/replicator_log_delivery"],
		])
	})

	#replication_info_list: close({
		consumer_group_replication!: matchN(1, [
			_#defs."/$defs/replication_info_list/$defs/consumer_group_replication",
			list.MinItems(1) & [..._#defs."/$defs/replication_info_list/$defs/consumer_group_replication"],
		])
		topic_replication!: matchN(1, [
			_#defs."/$defs/replication_info_list/$defs/topic_replication",
			list.MinItems(1) & [..._#defs."/$defs/replication_info_list/$defs/topic_replication"],
		])
		source_kafka_cluster_alias?: string
		source_kafka_cluster_arn?:   string
		source_kafka_cluster_id?:    string
		target_compression_type!:    string
		target_kafka_cluster_alias?: string
		target_kafka_cluster_arn?:   string
		target_kafka_cluster_id?:    string
	})

	#timeouts: close({
		create?: string
		delete?: string
		update?: string
	})

	_#defs: "/$defs/kafka_cluster/$defs/amazon_msk_cluster": close({msk_cluster_arn!: string})

	_#defs: "/$defs/kafka_cluster/$defs/apache_kafka_cluster": close({
		apache_kafka_cluster_id!: string
		bootstrap_broker_string!: string
	})

	_#defs: "/$defs/kafka_cluster/$defs/client_authentication": close({
		mtls?: matchN(1, [
			_#defs."/$defs/kafka_cluster/$defs/client_authentication/$defs/mtls",
			list.MaxItems(1) & [..._#defs."/$defs/kafka_cluster/$defs/client_authentication/$defs/mtls"],
		])
		sasl_scram?: matchN(1, [
			_#defs."/$defs/kafka_cluster/$defs/client_authentication/$defs/sasl_scram",
			list.MaxItems(1) & [..._#defs."/$defs/kafka_cluster/$defs/client_authentication/$defs/sasl_scram"],
		])
	})

	_#defs: "/$defs/kafka_cluster/$defs/client_authentication/$defs/mtls": close({secret_arn!: string})

	_#defs: "/$defs/kafka_cluster/$defs/client_authentication/$defs/sasl_scram": close({
		mechanism!:  string
		secret_arn!: string
	})

	_#defs: "/$defs/kafka_cluster/$defs/encryption_in_transit": close({root_ca_certificate!: string})

	_#defs: "/$defs/kafka_cluster/$defs/vpc_config": close({
		security_groups_ids?: [...string]
		subnet_ids!:          [...string]
	})

	_#defs: "/$defs/log_delivery/$defs/replicator_log_delivery": close({
		cloudwatch_logs?: matchN(1, [
			_#defs."/$defs/log_delivery/$defs/replicator_log_delivery/$defs/cloudwatch_logs",
			list.MaxItems(1) & [..._#defs."/$defs/log_delivery/$defs/replicator_log_delivery/$defs/cloudwatch_logs"],
		])
		firehose?: matchN(1, [
			_#defs."/$defs/log_delivery/$defs/replicator_log_delivery/$defs/firehose",
			list.MaxItems(1) & [..._#defs."/$defs/log_delivery/$defs/replicator_log_delivery/$defs/firehose"],
		])
		s3?: matchN(1, [
			_#defs."/$defs/log_delivery/$defs/replicator_log_delivery/$defs/s3",
			list.MaxItems(1) & [..._#defs."/$defs/log_delivery/$defs/replicator_log_delivery/$defs/s3"],
		])
	})

	_#defs: "/$defs/log_delivery/$defs/replicator_log_delivery/$defs/cloudwatch_logs": close({
		enabled!:   bool
		log_group?: string
	})

	_#defs: "/$defs/log_delivery/$defs/replicator_log_delivery/$defs/firehose": close({
		delivery_stream?: string
		enabled!:         bool
	})

	_#defs: "/$defs/log_delivery/$defs/replicator_log_delivery/$defs/s3": close({
		bucket?:  string
		enabled!: bool
		prefix?:  string
	})

	_#defs: "/$defs/replication_info_list/$defs/consumer_group_replication": close({
		consumer_group_offset_sync_mode?:     string
		consumer_groups_to_exclude?:          [...string]
		consumer_groups_to_replicate!:        [...string]
		detect_and_copy_new_consumer_groups?: bool
		synchronise_consumer_group_offsets?:  bool
	})

	_#defs: "/$defs/replication_info_list/$defs/topic_replication": close({
		starting_position?: matchN(1, [
			_#defs."/$defs/replication_info_list/$defs/topic_replication/$defs/starting_position",
			list.MaxItems(1) & [
				..._#defs."/$defs/replication_info_list/$defs/topic_replication/$defs/starting_position"
			],
		])
		topic_name_configuration?: matchN(1, [
			_#defs."/$defs/replication_info_list/$defs/topic_replication/$defs/topic_name_configuration",
			list.MaxItems(1) & [
				..._#defs."/$defs/replication_info_list/$defs/topic_replication/$defs/topic_name_configuration"
			],
		])
		copy_access_control_lists_for_topics?: bool
		copy_topic_configurations?:            bool
		detect_and_copy_new_topics?:           bool
		topics_to_exclude?:                    [...string]
		topics_to_replicate!:                  [...string]
	})

	_#defs: "/$defs/replication_info_list/$defs/topic_replication/$defs/starting_position": close({type?: string})

	_#defs: "/$defs/replication_info_list/$defs/topic_replication/$defs/topic_name_configuration": close(
		{type?: string},
	)
}
