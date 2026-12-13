package res

azurerm_app_service_managed_certificate: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_app_service_managed_certificate")
	close({
		timeouts?: #timeouts

		// The Canonical Name of the Certificate.
		canonical_name?: string

		// The ID of the App Service Custom Hostname Binding for the Certificate.
		custom_hostname_binding_id!: string

		// The expiration date of the Certificate.
		expiration_date?: string

		// The friendly name of the Certificate.
		friendly_name?: string

		// The list of Host Names for the Certificate.
		host_names?: [...string]
		id?:         string

		// The Start date for the Certificate.
		issue_date?: string

		// The issuer of the Certificate.
		issuer?: string

		// The Subject Name for the Certificate.
		subject_name?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The Certificate Thumbprint.
		thumbprint?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
