package data

azurerm_nginx_certificate: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_nginx_certificate")
	close({
		timeouts?: #timeouts

		// The path to the certificate file of the certificate.
		certificate_virtual_path?: string

		// The error code of the certificate error, if any.
		error_code?: string

		// The error message of the certificate error, if any.
		error_message?: string
		id?:            string

		// The date/time the certificate was created in Azure Key Vault.
		key_vault_secret_creation_date?: string

		// The ID of the Key Vault Secret for the certificate.
		key_vault_secret_id?: string

		// The version of the certificate.
		key_vault_secret_version?: string

		// The path to the key file of the certificate.
		key_virtual_path?: string

		// The name of the NGINX Certificate.
		name!: string

		// The ID of the NGINX Deployment that the certificate is associated with.
		nginx_deployment_id!: string

		// The SHA-1 thumbprint of the certificate.
		sha1_thumbprint?: string
	})

	#timeouts: close({read?: string})
}
