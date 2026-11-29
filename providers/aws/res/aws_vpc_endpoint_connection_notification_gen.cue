package res

aws_vpc_endpoint_connection_notification: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/aws_vpc_endpoint_connection_notification")
	close({
		connection_events!:           [...string]
		connection_notification_arn!: string
		id?:                          string
		notification_type?:           string

		// Region where this resource will be
		// [managed](https://docs.aws.amazon.com/general/latest/gr/rande.html#regional-endpoints).
		// Defaults to the Region set in the [provider
		// configuration](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#aws-configuration-reference).
		region?:                  string
		state?:                   string
		vpc_endpoint_id?:         string
		vpc_endpoint_service_id?: string
	})
}
