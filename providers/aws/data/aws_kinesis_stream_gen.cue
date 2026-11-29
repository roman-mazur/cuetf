package data

aws_kinesis_stream: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/aws_kinesis_stream")
	close({
		arn?:                    string
		closed_shards?:          [...string]
		creation_timestamp?:     number
		encryption_type?:        string
		id?:                     string
		kms_key_id?:             string
		max_record_size_in_kib?: number
		name!:                   string
		open_shards?:            [...string]

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:              string
		retention_period?:    number
		shard_level_metrics?: [...string]
		status?:              string
		stream_mode_details?: [...close({stream_mode?: string})]
		tags?: [string]: string
		warm_throughput?: [...close({
			current_mib_ps?: number
			target_mib_ps?:  number
		})]
	})
}
