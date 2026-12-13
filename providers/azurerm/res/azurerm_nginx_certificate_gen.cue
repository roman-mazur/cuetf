package res

azurerm_nginx_certificate: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_nginx_certificate")
	close({
		timeouts?: #timeouts

		// The path to the certificate file of this certificate.
		certificate_virtual_path!: string
		id?:                       string

		// The ID of the Key Vault Secret for this certificate.
		key_vault_secret_id!: string

		// The path to the key file of this certificate.
		key_virtual_path!: string

		// The name which should be used for this NGINX Certificate.
		name!: string

		// The ID of the NGINX Deployment that this Certificate should be associated with.
		nginx_deployment_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
