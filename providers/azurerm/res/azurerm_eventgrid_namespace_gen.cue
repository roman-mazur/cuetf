package res

import "list"

azurerm_eventgrid_namespace: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_eventgrid_namespace")
	close({
		identity?:                   matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		inbound_ip_rule?:            matchN(1, [#inbound_ip_rule, list.MaxItems(128) & [...#inbound_ip_rule]])
		timeouts?:                   #timeouts
		topic_spaces_configuration?: matchN(1, [#topic_spaces_configuration, [...#topic_spaces_configuration]])

		// The Capacity / Throughput Units for an Eventgrid Namespace.
		capacity?: number
		id?:       string

		// The Azure Region in which to provision the resource.
		location!: string

		// The name of the Event Grid Namespace resource.
		name!: string

		// Whether public network access is allowed for this server.
		public_network_access?: string

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// Which tier to use.
		sku?: string

		// A mapping of tags which should be assigned to the resource.
		tags?: [string]: string
	})

	#identity: close({
		// A set of User Assigned Managed Identity IDs to assign to this resource.
		identity_ids?: [...string]

		// The Principal ID associated with this Managed Service Identity.
		principal_id?: string

		// The Tenant ID associated with this Managed Service Identity.
		tenant_id?: string

		// The type of Managed Service Identity to configure on this resource.
		type!: string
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

	#topic_spaces_configuration: close({
		dynamic_routing_enrichment?: matchN(1, [
			_#defs."/$defs/topic_spaces_configuration/$defs/dynamic_routing_enrichment",
			[..._#defs."/$defs/topic_spaces_configuration/$defs/dynamic_routing_enrichment"],
		])
		static_routing_enrichment?: matchN(1, [
			_#defs."/$defs/topic_spaces_configuration/$defs/static_routing_enrichment",
			[..._#defs."/$defs/topic_spaces_configuration/$defs/static_routing_enrichment"],
		])

		// A list of alternative sources for the client authentication name from the client certificate.
		alternative_authentication_name_source?: [...string]

		// The maximum number of client sessions per authentication name.
		maximum_client_sessions_per_authentication_name?: number

		// The maximum session expiry interval allowed for all MQTT clients connecting
		// to the Event Grid namespace.
		maximum_session_expiry_in_hours?: number

		// The Event Grid topic resource ID to route messages to.
		route_topic_id?: string
	})

	_#defs: "/$defs/topic_spaces_configuration/$defs/dynamic_routing_enrichment": close({
		// The enrichment key.
		key!: string

		// The enrichment value.
		value!: string
	})

	_#defs: "/$defs/topic_spaces_configuration/$defs/static_routing_enrichment": close({
		// The enrichment key.
		key!: string

		// The enrichment value.
		value!: string
	})
}
