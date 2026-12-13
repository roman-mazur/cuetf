package res

import "list"

azurerm_eventgrid_partner_namespace: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_eventgrid_partner_namespace")
	close({
		inbound_ip_rule?: matchN(1, [#inbound_ip_rule, list.MaxItems(16) & [...#inbound_ip_rule]])
		timeouts?:        #timeouts

		// The endpoint for the Event Grid Partner Namespace.
		endpoint?: string
		id?:       string

		// Whether local authentication methods are enabled for the Event Grid Partner Namespace.
		local_authentication_enabled?: bool

		// The Azure Region in which to provision the resource.
		location!: string

		// The name which should be used for this Event Grid Partner Namespace.
		name!: string

		// The ID of the Event Grid Partner Registration.
		partner_registration_id!: string

		// The partner topic routing mode.
		partner_topic_routing_mode?: string

		// Whether public network access is allowed for this server.
		public_network_access?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#inbound_ip_rule: close({
		// The action to take when the rule is matched.
		action?: string

		// The IP mask (CIDR) to match on.
		ip_mask!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
