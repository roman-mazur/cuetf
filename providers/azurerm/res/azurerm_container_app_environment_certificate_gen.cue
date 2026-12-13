package res

import "list"

azurerm_container_app_environment_certificate: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_container_app_environment_certificate")
	close({
		certificate_key_vault?: matchN(1, [#certificate_key_vault, list.MaxItems(1) & [...#certificate_key_vault]])
		timeouts?:              #timeouts

		// The Certificate Private Key as a base64 encoded PFX or PEM.
		certificate_blob_base64?: string

		// The password for the Certificate.
		certificate_password?: string

		// The Container App Managed Environment ID to configure this Certificate on.
		container_app_environment_id!: string

		// The expiration date for the Certificate.
		expiration_date?: string
		id?:              string

		// The date of issue for the Certificate.
		issue_date?: string

		// The Certificate Issuer.
		issuer?: string

		// The name of the Container Apps Environment Certificate.
		name!: string

		// The Subject Name for the Certificate.
		subject_name?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The Thumbprint of the Certificate.
		thumbprint?: string
	})

	#certificate_key_vault: close({
		// The Managed Identity to authenticate with Azure Key Vault.
		identity?: string

		// The ID of the Key Vault Secret containing the certificate.
		key_vault_secret_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
