package res

aws_timestreaminfluxdb_db_backup: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_timestreaminfluxdb_db_backup")
	close({
		timeouts?: #timeouts

		// The allocated storage of the resource at the time of backup, in GiB.
		allocated_storage?: number
		arn?:               string

		// The time when the backup was created.
		created_at?: string

		// The DB instance type of the resource at the time of backup.
		db_instance_type?: string

		// The identifier of the DB parameter group associated with the backup.
		db_parameter_group_id?: string

		// The id of the DB instance or DB cluster to back up.
		db_resource_id!: string

		// The storage type of the resource at the time of backup.
		db_storage_type?: string

		// The deployment type of the resource that the backup was created from.
		deployment_type?: string

		// The engine type of the resource that the backup was created from.
		engine_type?: string

		// The date after which the backup will be automatically deleted.
		expires_after?: string

		// The failover mode of the resource at the time of backup.
		failover_mode?: string

		// The ARN of the Secrets Manager secret containing the InfluxDB auth parameters.
		influx_auth_parameters_secret_arn?: string
		id?:                                string

		// The AWS KMS key ARN used for encryption of the resource at the time of backup.
		kms_key_id?: string

		// The name of the backup. Must be unique within the account and Region.
		name!: string

		// The network type of the resource at the time of backup.
		network_type?: string

		// The port number of the resource at the time of backup.
		port?: number

		// Indicates whether the resource was publicly accessible at the time of backup.
		publicly_accessible?: bool

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?: string

		// The number of days to retain the backup. Valid values are 1 to 3650.
		retention_days?: number

		// The current status of the backup.
		status?: string

		// The type of backup.
		type?: string

		// The VPC security group IDs associated with the resource at the time of backup.
		vpc_security_group_ids?: [...string]
		tags?: [string]: string

		// The VPC subnet IDs associated with the resource at the time of backup.
		vpc_subnet_ids?: [...string]
		tags_all?: [string]: string
	})

	#timeouts: close({
		// A string that can be [parsed as a
		// duration](https://pkg.go.dev/time#ParseDuration) consisting of numbers and
		// unit suffixes, such as "30s" or "2h45m". Valid time units are "s" (seconds),
		// "m" (minutes), "h" (hours).
		create?: string

		// A string that can be [parsed as a
		// duration](https://pkg.go.dev/time#ParseDuration) consisting of numbers and
		// unit suffixes, such as "30s" or "2h45m". Valid time units are "s" (seconds),
		// "m" (minutes), "h" (hours). Setting a timeout for a Delete operation is only
		// applicable if changes are saved into state before the destroy operation
		// occurs.
		delete?: string
	})
}
