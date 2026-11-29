package res

aws_glue_catalog_table_optimizer: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_glue_catalog_table_optimizer")
	close({
		configuration?: matchN(1, [#configuration, [...#configuration]])
		catalog_id!:    string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:        string
		database_name!: string
		table_name!:    string
		type!:          string
	})

	#configuration: close({
		compaction_configuration?: matchN(1, [
			_#defs."/$defs/configuration/$defs/compaction_configuration",
			[..._#defs."/$defs/configuration/$defs/compaction_configuration"],
		])
		orphan_file_deletion_configuration?: matchN(1, [
			_#defs."/$defs/configuration/$defs/orphan_file_deletion_configuration",
			[..._#defs."/$defs/configuration/$defs/orphan_file_deletion_configuration"],
		])
		retention_configuration?: matchN(1, [
			_#defs."/$defs/configuration/$defs/retention_configuration",
			[..._#defs."/$defs/configuration/$defs/retention_configuration"],
		])
		enabled!:  bool
		role_arn!: string
	})

	_#defs: "/$defs/configuration/$defs/compaction_configuration": close({
		iceberg_configuration?: matchN(1, [
			_#defs."/$defs/configuration/$defs/compaction_configuration/$defs/iceberg_configuration",
			[..._#defs."/$defs/configuration/$defs/compaction_configuration/$defs/iceberg_configuration"],
		])
	})

	_#defs: "/$defs/configuration/$defs/compaction_configuration/$defs/iceberg_configuration": close({
		delete_file_threshold?: number
		min_input_files?:       number
		strategy?:              string
	})

	_#defs: "/$defs/configuration/$defs/orphan_file_deletion_configuration": close({
		iceberg_configuration?: matchN(1, [
			_#defs."/$defs/configuration/$defs/orphan_file_deletion_configuration/$defs/iceberg_configuration",
			[..._#defs."/$defs/configuration/$defs/orphan_file_deletion_configuration/$defs/iceberg_configuration"],
		])
	})

	_#defs: "/$defs/configuration/$defs/orphan_file_deletion_configuration/$defs/iceberg_configuration": close({
		location?:                             string
		orphan_file_retention_period_in_days?: number
		run_rate_in_hours?:                    number
	})

	_#defs: "/$defs/configuration/$defs/retention_configuration": close({
		iceberg_configuration?: matchN(1, [
			_#defs."/$defs/configuration/$defs/retention_configuration/$defs/iceberg_configuration",
			[..._#defs."/$defs/configuration/$defs/retention_configuration/$defs/iceberg_configuration"],
		])
	})

	_#defs: "/$defs/configuration/$defs/retention_configuration/$defs/iceberg_configuration": close({
		clean_expired_files?:               bool
		number_of_snapshots_to_retain?:     number
		run_rate_in_hours?:                 number
		snapshot_retention_period_in_days?: number
	})
}
