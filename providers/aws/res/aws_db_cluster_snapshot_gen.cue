package res

aws_db_cluster_snapshot: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_db_cluster_snapshot")
	close({
		timeouts?:          #timeouts
		allocated_storage?: number

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:                         string
		availability_zones?:             [...string]
		db_cluster_identifier!:          string
		db_cluster_snapshot_arn?:        string
		db_cluster_snapshot_identifier!: string
		engine?:                         string
		engine_version?:                 string
		id?:                             string
		kms_key_id?:                     string
		license_model?:                  string
		port?:                           number
		shared_accounts?:                [...string]
		snapshot_type?:                  string
		source_db_cluster_snapshot_arn?: string
		status?:                         string
		storage_encrypted?:              bool
		tags?: [string]:     string
		tags_all?: [string]: string
		vpc_id?: string
	})

	#timeouts: close({create?: string})
}
