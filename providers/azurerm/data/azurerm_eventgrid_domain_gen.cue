package data

azurerm_eventgrid_domain: {
	@jsonschema(schema="https://json-schema.org/draft/2020-12/schema")
	@jsonschema(id="https://github.com/roman-mazur/cuetf/schema/data/azurerm_eventgrid_domain")
	close({
		timeouts?: #timeouts

		// The Endpoint associated with the EventGrid Domain.
		endpoint?: string
		id?:       string

		// The schema in which incoming events will be published to this domain.
		input_schema?: string
		identity?: [...close({
			identity_ids?: [...string]
			principal_id?: string
			tenant_id?:    string
			type?:         string
		})]

		// The Azure Region in which the resource exists.
		location?: string
		inbound_ip_rule?: [...close({
			action?:  string
			ip_mask?: string
		})]

		// The name of the EventGrid Domain resource.
		name!: string
		input_mapping_default_values?: [...close({
			data_version?: string
			event_type?:   string
			subject?:      string
		})]

		// The primary access key associated with the EventGrid Domain.
		primary_access_key?: string
		input_mapping_fields?: [...close({
			data_version?: string
			event_time?:   string
			event_type?:   string
			id?:           string
			subject?:      string
			topic?:        string
		})]

		// Whether public network access is allowed for this server.
		public_network_access_enabled?: bool

		// The name of the resource group in which the resource is located.
		resource_group_name!: string

		// The secondary access key associated with the EventGrid Domain.
		secondary_access_key?: string

		// A mapping of tags assigned to the resource.
		tags?: [string]: string
	})

	#timeouts: close({read?: string})
}
