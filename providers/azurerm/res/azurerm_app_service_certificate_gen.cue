package res

azurerm_app_service_certificate: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_app_service_certificate")
	close({
		timeouts?: #timeouts

		// The ID of the associated App Service Plan.
		app_service_plan_id?: string

		// The expiration date for the certificate.
		expiration_date?: string

		// The friendly name of the certificate.
		friendly_name?: string

		// List of host names the certificate applies to.
		host_names?: [...string]

		// The ID of the App Service Environment where the certificate is in use.
		hosting_environment_profile_id?: string
		id?:                             string

		// The issue date for the certificate.
		issue_date?: string

		// The name of the certificate issuer.
		issuer?: string

		// The ID of the Key Vault.
		key_vault_id?: string

		// The ID of the Key Vault Secret.
		key_vault_secret_id?: string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the certificate.
		name!: string

		// The password to access the certificate's private key.
		password?: string

		// The base64-encoded contents of the certificate.
		pfx_blob?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The subject name of the certificate.
		subject_name?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The thumbprint for the certificate.
		thumbprint?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
