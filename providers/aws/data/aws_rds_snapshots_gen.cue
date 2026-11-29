package data

aws_rds_snapshots: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/aws_rds_snapshots")
	close({
		filter?:                 matchN(1, [#filter, [...#filter]])
		db_instance_identifier?: string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:                 string
		db_snapshot_identifier?: string
		include_public?:         bool
		include_shared?:         bool
		snapshot_type?:          string
		snapshots?: [...close({
			allocated_storage?:             number
			availability_zone?:             string
			db_instance_identifier?:        string
			db_snapshot_arn?:               string
			db_snapshot_identifier?:        string
			encrypted?:                     bool
			engine?:                        string
			engine_version?:                string
			iops?:                          number
			kms_key_id?:                    string
			license_model?:                 string
			option_group_name?:             string
			original_snapshot_create_time?: string
			port?:                          number
			snapshot_create_time?:          string
			snapshot_type?:                 string
			source_db_snapshot_identifier?: string
			source_region?:                 string
			status?:                        string
			storage_type?:                  string
			tag_list?: [...close({
				key?:   string
				value?: string
			})]
			vpc_id?: string
		})]
	})

	#filter: close({
		name!:   string
		values!: [...string]
	})
}
