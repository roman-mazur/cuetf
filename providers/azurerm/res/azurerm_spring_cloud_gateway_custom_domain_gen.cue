package res

azurerm_spring_cloud_gateway_custom_domain: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_spring_cloud_gateway_custom_domain")
	close({
		timeouts?: #timeouts
		id?:       string

		// The name which should be used for this Spring Cloud Gateway Custom Domain.
		name!: string

		// The ID of the Spring Cloud Gateway.
		spring_cloud_gateway_id!: string

		// The thumbprint of the Spring Cloud Certificate that binds to the Spring Cloud
		// Gateway Custom Domain.
		thumbprint?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
