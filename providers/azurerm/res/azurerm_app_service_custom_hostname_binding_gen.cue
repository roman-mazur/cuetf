package res

azurerm_app_service_custom_hostname_binding: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_app_service_custom_hostname_binding")
	close({
		timeouts?: #timeouts

		// The name of the App Service in which to add the Custom Hostname Binding.
		app_service_name!: string

		// The Custom Hostname to use for the App Service, example `www.example.com`.
		hostname!: string
		id?:       string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The SSL type.
		ssl_state?: string

		// The SSL certificate thumbprint.
		thumbprint?: string

		// The virtual IP address assigned to the hostname if IP based SSL is enabled.
		virtual_ip?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
