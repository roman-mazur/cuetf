package res

azurerm_sentinel_data_connector_aws_s3: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_sentinel_data_connector_aws_s3")
	close({
		timeouts?: #timeouts

		// The ARN of the AWS role, which is connected to this AWS S3 Data Connector.
		// See the [Azure
		// document](https://learn.microsoft.com/azure/sentinel/connect-aws?tabs=s3#create-an-aws-assumed-role-and-grant-access-to-the-aws-sentinel-account)
		// for details.
		aws_role_arn!: string

		// The name of the Log Analytics table that will store the ingested data.
		destination_table!: string
		id?:                string

		// The ID of the Log Analytics Workspace that this AWS S3 Data Connector resides in.
		log_analytics_workspace_id!: string

		// The name which should be used for this AWS S3 Data Connector.
		name!: string

		// A list of AWS SQS URLs for the AWS S3 Data Connector.
		sqs_urls!: [...string]
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
