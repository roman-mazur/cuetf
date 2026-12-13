package data

azurerm_container_app_environment_certificate: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_container_app_environment_certificate")
	close({
		timeouts?: #timeouts

		// The ID of the Container App Environment to configure this Certificate on.
		container_app_environment_id!: string

		// The expiration date for the Certificate.
		expiration_date?: string
		id?:              string

		// The date of issue for the Certificate.
		issue_date?: string

		// The Certificate Issuer.
		issuer?: string

		// The name of the Container Apps Certificate.
		name!: string

		// The Subject Name for the Certificate.
		subject_name?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string

		// The Thumbprint of the Certificate.
		thumbprint?: string
	})

	#timeouts: close({read?: string})
}
