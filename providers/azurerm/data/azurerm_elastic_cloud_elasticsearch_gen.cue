package data

azurerm_elastic_cloud_elasticsearch: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_elastic_cloud_elasticsearch")
	close({
		logs?:     matchN(1, [#logs, [...#logs]])
		timeouts?: #timeouts

		// The ID of the Deployment within Elastic Cloud.
		elastic_cloud_deployment_id?: string

		// The Email Address which is associated with this Elasticsearch account.
		elastic_cloud_email_address?:   string
		elastic_cloud_sso_default_url?: string

		// The ID of the User Account within Elastic Cloud.
		elastic_cloud_user_id?: string

		// The URL to the Elasticsearch Service associated with this Elasticsearch.
		elasticsearch_service_url?: string

		// The URL to the Kibana Dashboard associated with this Elasticsearch.
		kibana_service_url?: string
		id?:                 string

		// The URI used for SSO to the Kibana Dashboard associated with this Elasticsearch.
		kibana_sso_uri?: string

		// The Azure Region in which the resource exists.
		location?: string

		// Whether monitoring is enabled on this Elasticsearch.
		monitoring_enabled?: bool

		// The name of the Elasticsearch resource.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The name of the SKU used for this Elasticsearch.
		sku_name?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#logs: close({
		filtering_tag?: [...close({
			action?: string
			name?:   string
			value?:  string
		})]

		// Whether the Azure Activity Logs are sent to the Elasticsearch cluster.
		send_activity_logs?: bool

		// Whether the AzureAD Logs are sent to the Elasticsearch cluster.
		send_azuread_logs?: bool

		// Whether the Azure Subscription Logs are sent to the Elasticsearch cluster.
		send_subscription_logs?: bool
	})

	#timeouts: close({read?: string})
}
