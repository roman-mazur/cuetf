package res

azurerm_application_load_balancer_security_policy: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_application_load_balancer_security_policy")
	close({
		timeouts?: #timeouts

		// The ID of the Application Load Balancer.
		application_load_balancer_id!: string
		id?:                           string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Application Load Balancer Security Policy.
		name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string

		// The ID of the Web Application Firewall Policy.
		web_application_firewall_policy_id!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
