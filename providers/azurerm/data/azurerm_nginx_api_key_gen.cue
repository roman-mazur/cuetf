package data

azurerm_nginx_api_key: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_nginx_api_key")
	close({
		timeouts?: #timeouts

		// The RFC3339 formatted time after which this Dataplane API Key is no longer valid.
		end_date_time?: string

		// The first three characters of the secret text to help identify it in use.
		hint?: string
		id?:   string

		// The name of the NGINX Dataplane API Key.
		name!: string

		// The ID of the NGINX Deployment that the API key is associated with.
		nginx_deployment_id!: string
	})

	#timeouts: close({read?: string})
}
