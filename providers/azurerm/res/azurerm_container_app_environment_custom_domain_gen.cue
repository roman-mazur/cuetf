package res

azurerm_container_app_environment_custom_domain: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_container_app_environment_custom_domain")
	close({
		timeouts?: #timeouts

		// The bundle of Private Key and Certificate for the Custom DNS Suffix as a
		// base64 encoded PFX or PEM.
		certificate_blob_base64!: string

		// The password for the Certificate bundle.
		certificate_password!: string

		// The ID of the Container Apps Managed Environment.
		container_app_environment_id!: string

		// Custom DNS Suffix for the Container App Environment.
		dns_suffix!: string
		id?:         string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
