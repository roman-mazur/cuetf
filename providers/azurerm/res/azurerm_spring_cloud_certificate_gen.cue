package res

azurerm_spring_cloud_certificate: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_spring_cloud_certificate")
	close({
		timeouts?: #timeouts

		// The content of uploaded certificate.
		certificate_content?: string

		// Whether the private key should be excluded from the Key Vault Certificate.
		exclude_private_key?: bool
		id?:                  string

		// The ID of the Key Vault Certificate resource.
		key_vault_certificate_id?: string

		// The name of the Spring Cloud Certificate.
		name!: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The name of the Spring Cloud Service resource.
		service_name!: string

		// The thumbprint of the Spring Cloud Certificate.
		thumbprint?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
