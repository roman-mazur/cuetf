package res

azurerm_app_service_slot_custom_hostname_binding: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_app_service_slot_custom_hostname_binding")
	close({
		timeouts?: #timeouts

		// The ID of the App Service Slot.
		app_service_slot_id!: string

		// The Custom Hostname to use for the App Service, example `www.example.com`.
		hostname!: string
		id?:       string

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
