package res

azurerm_nginx_api_key: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_nginx_api_key")
	close({
		timeouts?: #timeouts

		// The RFC3339 formatted date-time after which this Dataplane API Key is no
		// longer valid. The maximum value is now+2y.
		end_date_time!: string

		// The first three characters of the secret text to help identify it in use.
		hint?: string
		id?:   string

		// The name of the NGINX Dataplane API Key.
		name!: string

		// The ID of the NGINX Deployment that the API key is associated with.
		nginx_deployment_id!: string

		// The value used as the Dataplane API Key. The API key requirements can be
		// found in the [NGINXaaS
		// Documentation](https://docs.nginx.com/nginxaas/azure/quickstart/loadbalancer-kubernetes/#create-an-nginxaas-data-plane-api-key).
		secret_text!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
