package res

import "list"

aws_athena_workgroup: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_athena_workgroup")
	close({
		configuration?: matchN(1, [#configuration, list.MaxItems(1) & [...#configuration]])
		arn?:           string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:        string
		description?:   string
		force_destroy?: bool
		id?:            string
		name!:          string
		state?:         string
		tags?: [string]:     string
		tags_all?: [string]: string
	})

	#configuration: close({
		customer_content_encryption_configuration?: matchN(1, [
			_#defs."/$defs/configuration/$defs/customer_content_encryption_configuration",
			list.MaxItems(1) & [..._#defs."/$defs/configuration/$defs/customer_content_encryption_configuration"],
		])
		engine_version?: matchN(1, [
			_#defs."/$defs/configuration/$defs/engine_version",
			list.MaxItems(1) & [..._#defs."/$defs/configuration/$defs/engine_version"],
		])
		identity_center_configuration?: matchN(1, [
			_#defs."/$defs/configuration/$defs/identity_center_configuration",
			list.MaxItems(1) & [..._#defs."/$defs/configuration/$defs/identity_center_configuration"],
		])
		managed_query_results_configuration?: matchN(1, [
			_#defs."/$defs/configuration/$defs/managed_query_results_configuration",
			list.MaxItems(1) & [..._#defs."/$defs/configuration/$defs/managed_query_results_configuration"],
		])
		monitoring_configuration?: matchN(1, [
			_#defs."/$defs/configuration/$defs/monitoring_configuration",
			list.MaxItems(1) & [..._#defs."/$defs/configuration/$defs/monitoring_configuration"],
		])
		query_results_s3_access_grants_configuration?: matchN(1, [
			_#defs."/$defs/configuration/$defs/query_results_s3_access_grants_configuration",
			list.MaxItems(1) & [..._#defs."/$defs/configuration/$defs/query_results_s3_access_grants_configuration"],
		])
		result_configuration?: matchN(1, [
			_#defs."/$defs/configuration/$defs/result_configuration",
			list.MaxItems(1) & [..._#defs."/$defs/configuration/$defs/result_configuration"],
		])
		bytes_scanned_cutoff_per_query?:          number
		enable_minimum_encryption_configuration?: bool
		enforce_workgroup_configuration?:         bool
		execution_role?:                          string
		publish_cloudwatch_metrics_enabled?:      bool
		requester_pays_enabled?:                  bool
	})

	_#defs: "/$defs/configuration/$defs/customer_content_encryption_configuration": close({kms_key?: string})

	_#defs: "/$defs/configuration/$defs/engine_version": close({
		effective_engine_version?: string
		selected_engine_version?:  string
	})

	_#defs: "/$defs/configuration/$defs/identity_center_configuration": close({
		enable_identity_center?:       bool
		identity_center_instance_arn?: string
	})

	_#defs: "/$defs/configuration/$defs/managed_query_results_configuration": close({
		encryption_configuration?: matchN(1, [
			_#defs."/$defs/configuration/$defs/managed_query_results_configuration/$defs/encryption_configuration",
			list.MaxItems(1) & [
				..._#defs."/$defs/configuration/$defs/managed_query_results_configuration/$defs/encryption_configuration"
			],
		])
		enabled?: bool
	})

	_#defs: "/$defs/configuration/$defs/managed_query_results_configuration/$defs/encryption_configuration": close(
		{kms_key?: string},
	)

	_#defs: "/$defs/configuration/$defs/monitoring_configuration": close({
		cloud_watch_logging_configuration?: matchN(1, [
			_#defs."/$defs/configuration/$defs/monitoring_configuration/$defs/cloud_watch_logging_configuration",
			list.MaxItems(1) & [
				..._#defs."/$defs/configuration/$defs/monitoring_configuration/$defs/cloud_watch_logging_configuration"
			],
		])
		managed_logging_configuration?: matchN(1, [
			_#defs."/$defs/configuration/$defs/monitoring_configuration/$defs/managed_logging_configuration",
			list.MaxItems(1) & [
				..._#defs."/$defs/configuration/$defs/monitoring_configuration/$defs/managed_logging_configuration"
			],
		])
		s3_logging_configuration?: matchN(1, [
			_#defs."/$defs/configuration/$defs/monitoring_configuration/$defs/s3_logging_configuration",
			list.MaxItems(1) & [
				..._#defs."/$defs/configuration/$defs/monitoring_configuration/$defs/s3_logging_configuration"
			],
		])
	})

	_#defs: "/$defs/configuration/$defs/monitoring_configuration/$defs/cloud_watch_logging_configuration": close({
		log_type?: matchN(1, [
			_#defs."/$defs/configuration/$defs/monitoring_configuration/$defs/cloud_watch_logging_configuration/$defs/log_type",
			[
				..._#defs."/$defs/configuration/$defs/monitoring_configuration/$defs/cloud_watch_logging_configuration/$defs/log_type"
			],
		])
		enabled!:                bool
		log_group?:              string
		log_stream_name_prefix?: string
	})

	_#defs:
		"/$defs/configuration/$defs/monitoring_configuration/$defs/cloud_watch_logging_configuration/$defs/log_type": close({
			key!:    string
			values!: [...string]
		})

	_#defs: "/$defs/configuration/$defs/monitoring_configuration/$defs/managed_logging_configuration": close({
		enabled!: bool
		kms_key?: string
	})

	_#defs: "/$defs/configuration/$defs/monitoring_configuration/$defs/s3_logging_configuration": close({
		enabled!:      bool
		kms_key?:      string
		log_location?: string
	})

	_#defs: "/$defs/configuration/$defs/query_results_s3_access_grants_configuration": close({
		authentication_type!:      string
		create_user_level_prefix?: bool
		enable_s3_access_grants!:  bool
	})

	_#defs: "/$defs/configuration/$defs/result_configuration": close({
		acl_configuration?: matchN(1, [
			_#defs."/$defs/configuration/$defs/result_configuration/$defs/acl_configuration",
			list.MaxItems(1) & [..._#defs."/$defs/configuration/$defs/result_configuration/$defs/acl_configuration"],
		])
		encryption_configuration?: matchN(1, [
			_#defs."/$defs/configuration/$defs/result_configuration/$defs/encryption_configuration",
			list.MaxItems(1) & [
				..._#defs."/$defs/configuration/$defs/result_configuration/$defs/encryption_configuration"
			],
		])
		expected_bucket_owner?: string
		output_location?:       string
	})

	_#defs: "/$defs/configuration/$defs/result_configuration/$defs/acl_configuration": close({s3_acl_option!: string})

	_#defs: "/$defs/configuration/$defs/result_configuration/$defs/encryption_configuration": close({
		encryption_option?: string
		kms_key_arn?:       string
	})
}
