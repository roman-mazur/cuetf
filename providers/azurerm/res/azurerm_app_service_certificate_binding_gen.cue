package res

azurerm_app_service_certificate_binding: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_app_service_certificate_binding")
	close({
		timeouts?: #timeouts

		// The name of the App Service to which the certificate was bound.
		app_service_name?: string

		// The ID of the certificate to bind to the custom domain.
		certificate_id!: string

		// The hostname of the bound certificate.
		hostname?: string

		// The ID of the Custom Domain/Hostname Binding.
		hostname_binding_id!: string
		id?:                  string

		// The type of certificate binding.
		ssl_state!: string

		// The certificate thumbprint.
		thumbprint?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
