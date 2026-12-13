package res

azurerm_container_app_custom_domain: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_container_app_custom_domain")
	close({
		timeouts?: #timeouts

		// The Certificate Binding type.
		certificate_binding_type?: string

		// The ID of the Container App Environment Certificate to use.
		container_app_environment_certificate_id?: string

		// The ID of the Container App Environment Managed Certificate to use.
		container_app_environment_managed_certificate_id?: string

		// The ID of the Container App to which this Custom Domain should be bound.
		container_app_id!: string
		id?:               string

		// The fully qualified name of the Custom Domain.
		name!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
	})
}
