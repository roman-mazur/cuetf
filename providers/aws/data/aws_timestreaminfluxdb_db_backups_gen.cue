package data

aws_timestreaminfluxdb_db_backups: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/aws_timestreaminfluxdb_db_backups")
	close({
		backups?: [...close({
			arn?:             string
			created_at?:      string
			db_resource_id?:  string
			deployment_type?: string
			engine_type?:     string
			expires_after?:   string
			id?:              string
			kms_key_id?:      string
			name?:            string
			status?:          string
			type?:            string
		})]

		// The id of the DB instance or DB cluster to list backups for. If omitted, all
		// backups in the account and Region are returned.
		db_resource_id?: string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?: string
	})
}
