package res

azurerm_application_load_balancer_subnet_association: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_application_load_balancer_subnet_association")
	close({
		timeouts?: #timeouts

		// The ID of the Application Gateway for Containers.
		application_load_balancer_id!: string
		id?:                           string

		// The name which should be used for this Application Gateway for Containers Association.
		name!: string

		// The ID of the Subnet.
		subnet_id!: string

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
