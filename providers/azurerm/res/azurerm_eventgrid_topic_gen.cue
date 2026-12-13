package res

import "list"

azurerm_eventgrid_topic: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/res/azurerm_eventgrid_topic")
	close({
		identity?: matchN(1, [#identity, list.MaxItems(1) & [...#identity]])
		input_mapping_default_values?: matchN(1, [
			#input_mapping_default_values,
			list.MaxItems(1) & [...#input_mapping_default_values],
		])
		input_mapping_fields?: matchN(1, [#input_mapping_fields, list.MaxItems(1) & [...#input_mapping_fields]])
		timeouts?:             #timeouts

		// The data residency boundary.
		data_residency_boundary?: string

		// The Endpoint associated with the EventGrid Topic.
		endpoint?: string
		id?:       string

		// The schema in which incoming events will be published to this domain.
		input_schema?: string
		inbound_ip_rule?: [...close({
			action?:  string
			ip_mask?: string
		})]

		// Whether local authentication methods are enabled for the EventGrid Topic.
		local_auth_enabled?: bool

		// The Azure Region in which to provision the resource.
		location!: string

		// The minimum supported TLS version.
		minimum_tls_version?: string

		// The name of the EventGrid Topic resource.
		name!: string

		// The Primary Shared Access Key associated with the EventGrid Topic.
		primary_access_key?: string

		// Whether public network access is allowed for this server.
		public_network_access_enabled?: bool

		// The name of the resource group in which to create the resource.
		resource_group_name!: string

		// The Secondary Shared Access Key associated with the EventGrid Topic.
		secondary_access_key?: string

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

	#input_mapping_default_values: close({
		// The default data version of the EventGrid Event to associate with the domain.
		data_version?: string

		// The default event type of the EventGrid Event to associate with the domain.
		event_type?: string

		// The default subject of the EventGrid Event to associate with the domain.
		subject?: string
	})

	#input_mapping_fields: close({
		// The data version of the EventGrid Event to associate with the domain.
		data_version?: string

		// The event time of the EventGrid Event to associate with the domain.
		event_time?: string

		// The event type of the EventGrid Event to associate with the domain.
		event_type?: string

		// The ID of the EventGrid Event to associate with the domain.
		id?: string

		// The subject of the EventGrid Event to associate with the domain.
		subject?: string

		// The topic of the EventGrid Event to associate with the domain.
		topic?: string
	})

	#timeouts: close({
		create?: string
		delete?: string
		read?:   string
		update?: string
	})
}
