package res

azurerm_nginx_configuration: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_nginx_configuration")
	close({
		config_file?:    matchN(1, [#config_file, [...#config_file]])
		protected_file?: matchN(1, [#protected_file, [...#protected_file]])
		timeouts?:       #timeouts
		id?:             string

		// The ID of the Nginx Deployment.
		nginx_deployment_id!: string

		// The package data for this configuration.
		package_data?: string

		// The root file path of this Nginx Configuration.
		root_file!: string
	})

	#config_file: close({
		// The base-64 encoded contents of this config file.
		content!: string

		// The path of this config file.
		virtual_path!: string
	})

	#protected_file: close({
		// The base-64 encoded contents of this config file.
		content!: string

		// The hash of the contents of this configuration file prefixed by the algorithm used.
		content_hash?: string

		// The path of this config file.
		virtual_path!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
