package res

import "list"

azurerm_eventgrid_partner_namespace: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_eventgrid_partner_namespace")
	close({
		inbound_ip_rule?:              matchN(1, [#inbound_ip_rule, list.MaxItems(16) & [...#inbound_ip_rule]])
		timeouts?:                     #timeouts
		endpoint?:                     string
		id?:                           string
		local_authentication_enabled?: bool
		location!:                     string
		name!:                         string
		partner_registration_id!:      string
		partner_topic_routing_mode?:   string
		public_network_access?:        string
		resource_group_name!:          string
		tags?: [string]: string
	})

	#inbound_ip_rule: close({
		action?:  string
		ip_mask!: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
