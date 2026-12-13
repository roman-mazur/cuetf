package res

azurerm_automation_certificate: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_automation_certificate")
	close({
		timeouts?: #timeouts

		// The name of the Automation Account in which the Certificate is created.
		automation_account_name!: string

		// Base64 encoded value of the certificate.
		base64!: string

		// The description of this Automation Certificate.
		description?: string

		// The is exportable flag of the certificate.
		exportable?: bool
		id?:         string

		// The name of the Certificate.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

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
