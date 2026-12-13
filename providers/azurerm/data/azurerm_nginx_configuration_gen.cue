package data

azurerm_nginx_configuration: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_nginx_configuration")
	close({
		timeouts?: #timeouts
		config_file?: [...close({
			content?:      string
			virtual_path?: string
		})]

		// The ID of the Nginx Deployment.
		nginx_deployment_id!: string
		id?:                  string

		// The package data for this configuration.
		package_data?: string

		// The root file path of this Nginx Configuration.
		root_file?: string
		protected_file?: [...close({
			content_hash?: string
			virtual_path?: string
		})]
	})

	#timeouts: close({read?: string})
}
