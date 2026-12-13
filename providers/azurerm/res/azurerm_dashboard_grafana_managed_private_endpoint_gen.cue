package res

azurerm_dashboard_grafana_managed_private_endpoint: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_dashboard_grafana_managed_private_endpoint")
	close({
		timeouts?: #timeouts

		// The ID of the associated managed Grafana.
		grafana_id!: string

		// A list of Private Link group IDs. The value of this will depend on the
		// Private Link resource to which you are connecting.
		group_ids?: [...string]
		id?:        string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Dashboard Grafana Managed Private Endpoint.
		name!: string

		// The ID of the resource to which this Dashboard Grafana Managed Private Endpoint will connect.
		private_link_resource_id!: string

		// The region in which to create the Private Link.
		private_link_resource_region?: string

		// A domain name for this endpoint to be used within Grafana.
		private_link_service_url?: string

		// A message to provide in the request which will be seen by approvers.
		request_message?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
