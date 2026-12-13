package res

azurerm_app_service_public_certificate: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_app_service_public_certificate")
	close({
		timeouts?: #timeouts

		// The name of the App Service.
		app_service_name!: string

		// The base64-encoded contents of the certificate.
		blob!: string

		// The location of the certificate.
		certificate_location!: string

		// The name of the public certificate.
		certificate_name!: string
		id?:               string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The thumbprint of the public certificate.
		thumbprint?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
