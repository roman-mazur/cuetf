package res

azurerm_application_load_balancer_frontend: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_application_load_balancer_frontend")
	close({
		timeouts?: #timeouts

		// The ID of the Application Gateway for Containers.
		application_load_balancer_id!: string

		// The Fully Qualified Domain Name of the DNS record associated to an
		// Application Gateway for Containers Frontend.
		fully_qualified_domain_name?: string
		id?:                          string

		// The name which should be used for this Application Gateway for Containers Frontend.
		name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
