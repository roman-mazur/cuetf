package res

azurerm_spring_cloud_custom_domain: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_spring_cloud_custom_domain")
	close({
		timeouts?: #timeouts

		// The name of the Spring Cloud Certificate that binds to the Spring Cloud Custom Domain.
		certificate_name?: string
		id?:               string

		// The name of the Spring Cloud Custom Domain.
		name!: string

		// The resource ID of the Spring Cloud Application.
		spring_cloud_app_id!: string

		// The thumbprint of the Spring Cloud Certificate that binds to the Spring Cloud Custom Domain.
		thumbprint?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
