package data

aws_s3_bucket_notification: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/aws_s3_bucket_notification")
	close({
		bucket!:      string
		eventbridge?: bool
		lambda_function?: [...close({
			events?:              [...string]
			filter_prefix?:       string
			filter_suffix?:       string
			id?:                  string
			lambda_function_arn?: string
		})]
		queue?: [...close({
			events?:        [...string]
			filter_prefix?: string
			filter_suffix?: string
			id?:            string
			queue_arn?:     string
		})]

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?: string
		topic?: [...close({
			events?:        [...string]
			filter_prefix?: string
			filter_suffix?: string
			id?:            string
			topic_arn?:     string
		})]
	})
}
