package res

import "list"

azurerm_elastic_cloud_elasticsearch: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_elastic_cloud_elasticsearch")
	close({
		logs?:     matchN(1, [#logs, list.MaxItems(1) & [...#logs]])
		timeouts?: #timeouts

		// The ID of the Deployment within Elastic Cloud.
		elastic_cloud_deployment_id?: string

		// The Email Address which should be associated with this Elasticsearch account.
		elastic_cloud_email_address!:   string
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

		// The Azure Region in which to provision the resource.
		location!: string

		// Whether the Elasticsearch should have monitoring configured.
		monitoring_enabled?: bool

		// The name which should be used for this Elasticsearch resource.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The name of the SKU for this Elasticsearch.
		sku_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#logs: close({
		filtering_tag?: matchN(1, [
			_#defs."/$defs/logs/$defs/filtering_tag",
			[..._#defs."/$defs/logs/$defs/filtering_tag"],
		])

		// Whether the Azure Activity Logs should be sent to the Elasticsearch cluster.
		send_activity_logs?: bool

		// Whether the AzureAD Logs should be sent to the Elasticsearch cluster.
		send_azuread_logs?: bool

		// Whether the Azure Subscription Logs should be sent to the Elasticsearch cluster.
		send_subscription_logs?: bool
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})

	_#defs: "/$defs/logs/$defs/filtering_tag": close({
		// The type of action which should be taken when the Tag matches the `name` and `value`.
		action!: string

		// The name (key) of the Tag which should be filtered.
		name!: string

		// The value of the Tag which should be filtered.
		value!: string
	})
}
