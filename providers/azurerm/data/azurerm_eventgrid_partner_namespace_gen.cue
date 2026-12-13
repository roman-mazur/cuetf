package data

azurerm_eventgrid_partner_namespace: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_eventgrid_partner_namespace")
	close({
		timeouts?: #timeouts

		// The endpoint for the Event Grid Partner Namespace.
		endpoint?: string
		id?:       string

		// Whether local authentication methods are enabled for the Event Grid Partner Namespace.
		local_authentication_enabled?: bool
		inbound_ip_rule?: [...close({
			action?:  string
			ip_mask?: string
		})]

		// The Azure Region in which the resource exists.
		location?: string

		// The name of the Event Grid Partner Namespace resource.
		name!: string

		// The resource ID of the partner registration associated with this Event Grid Partner Namespace.
		partner_registration_id?: string

		// The partner topic routing mode.
		partner_topic_routing_mode?: string

		// Whether public network access is allowed for this server.
		public_network_access?: string

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
