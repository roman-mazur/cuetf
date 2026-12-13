package data

azurerm_app_service_certificate: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_app_service_certificate")
	close({
		timeouts?: #timeouts

		// The expiration date for the certificate.
		expiration_date?: string

		// The friendly name of the certificate.
		friendly_name?: string

		// List of host names the certificate applies to.
		host_names?: [...string]
		id?:         string

		// The issue date for the certificate.
		issue_date?: string

		// The name of the certificate issuer.
		issuer?: string

		// The Azure Region in which the resource exists.
		location?: string

		// The name of the certificate.
		name!: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The subject name of the certificate.
		subject_name?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The thumbprint for the certificate.
		thumbprint?: string
	})

	#timeouts: close({read?: string})
}
