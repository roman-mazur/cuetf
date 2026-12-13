package res

azurerm_sentinel_data_connector_aws_cloud_trail: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_sentinel_data_connector_aws_cloud_trail")
	close({
		timeouts?: #timeouts

		// The ARN of the AWS CloudTrail role, which is connected to this AWS CloudTrail Data Connector.
		aws_role_arn!: string
		id?:           string

		// The ID of the Log Analytics Workspace that this AWS CloudTrail Data Connector resides in.
		log_analytics_workspace_id!: string

		// The name which should be used for this AWS CloudTrail Data Connector.
		name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
